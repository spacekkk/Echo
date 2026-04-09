import os
import re
import struct
import subprocess
from pathlib import Path
from elftools.elf.elffile import ELFFile


def try_decode_c_string(data: bytes, max_len: int = 4096):
    end = data.find(b"\x00")
    if end == -1:
        return None
    raw = data[: min(end, max_len)]
    if not raw:
        return ""
    if all(b in (9, 10, 13) or 32 <= b < 127 for b in raw):
        try:
            return raw.decode("utf-8")
        except Exception:
            return None
    return None


def is_branch_like_insn(text: str) -> bool:
    text = text.strip()
    return text.startswith((
        "call", "jmp", "je", "jne", "jg", "jge", "jl", "jle",
        "ja", "jae", "jb", "jbe", "jo", "jno", "js", "jns",
        "jp", "jnp", "jz", "jnz", "loop"
    ))


def is_control_flow_insn(text: str) -> bool:
    text = text.strip()
    return text.startswith((
        "call", "jmp", "je", "jne", "jg", "jge", "jl", "jle",
        "ja", "jae", "jb", "jbe", "jo", "jno", "js", "jns",
        "jp", "jnp", "jz", "jnz", "ret", "loop"
    ))


def is_constant_section(sec_name: str) -> bool:
    return (
        sec_name == ".rodata"
        or sec_name.startswith(".rodata.")
        or sec_name == ".data.rel.ro"
        or sec_name.startswith(".data.rel.ro.")
    )


def is_global_like_section(sec_name: str) -> bool:
    return (
        sec_name == ".data"
        or sec_name.startswith(".data.")
        or sec_name == ".bss"
        or sec_name.startswith(".bss.")
        or sec_name == ".got"
        or sec_name.startswith(".got.")
        or sec_name == ".data.rel.local"
        or sec_name.startswith(".data.rel.local.")
    )


class DisAssembler:
    def __init__(self, data_info: bool = True, func_name: str = "func0"):
        self.data_info = data_info
        self.func_name = func_name

    def _load_sections(self, fpath: str):
        self.sections = []
        self.section_bytes = {}
        with open(fpath, "rb") as f:
            elf = ELFFile(f)
            for sec in elf.iter_sections():
                size = sec["sh_size"]
                if size == 0:
                    continue
                name = sec.name
                addr = sec["sh_addr"]
                end = addr + size
                self.sections.append({
                    "name": name,
                    "addr": addr,
                    "end": end,
                    "size": size,
                })
                try:
                    self.section_bytes[name] = sec.data()
                except Exception:
                    pass

    def _addr_to_section(self, addr: int):
        for sec in self.sections:
            if sec["addr"] <= addr < sec["end"]:
                return sec
        return None

    def _get_cst_width(self, sec_name: str):
        m = re.fullmatch(r"\.rodata\.cst(\d+)", sec_name)
        if not m:
            return None
        bits = int(m.group(1))
        if bits % 8 != 0:
            return None
        return bits // 8

    def _get_const_object(self, sec_name: str, sec_addr: int, target_addr: int):
        data = self.section_bytes.get(sec_name)
        if data is None:
            return None

        sec_off = target_addr - sec_addr
        if sec_off < 0 or sec_off >= len(data):
            return None

        tail = data[sec_off:]

        if sec_name.startswith(".rodata.str"):
            s = try_decode_c_string(tail)
            if s is None:
                return None
            nul = data.find(b"\x00", sec_off)
            if nul == -1:
                return None
            raw = data[sec_off:nul + 1]
            return {
                "kind": "str",
                "section_offset": sec_off,
                "raw": raw,
                "str": s,
            }

        if sec_name == ".rodata" or sec_name.startswith(".data.rel.ro"):
            s = try_decode_c_string(tail)
            if s is not None and len(s) >= 4:
                nul = data.find(b"\x00", sec_off)
                if nul != -1:
                    raw = data[sec_off:nul + 1]
                    return {
                        "kind": "str",
                        "section_offset": sec_off,
                        "raw": raw,
                        "str": s,
                    }

        cst_width = self._get_cst_width(sec_name)
        if cst_width is not None:
            base = (sec_off // cst_width) * cst_width
            end = min(len(data), base + cst_width)
            raw = data[base:end]
            return {
                "kind": "cst",
                "section_offset": base,
                "raw": raw,
            }

        remain = len(data) - sec_off
        if remain >= 8:
            width = 8
        elif remain >= 4:
            width = 4
        else:
            width = remain
        raw = data[sec_off: sec_off + width]
        return {
            "kind": "cst",
            "section_offset": sec_off,
            "raw": raw,
        }

    def _format_const_obj(self, obj: dict):
        raw = obj["raw"]
        out = []

        if obj["kind"] == "str":
            out.append(f"[view: str] {obj['str']!r}")
            return "\n".join(out)

        if len(raw) >= 4:
            u32 = struct.unpack("<I", raw[:4])[0]
            i32 = struct.unpack("<i", raw[:4])[0]
            f32 = struct.unpack("<f", raw[:4])[0]
            out.append(f"[view: u32] {u32}")
            out.append(f"[view: i32] {i32}")
            out.append(f"[view: f32] {f32}")

        if len(raw) >= 8:
            u64 = struct.unpack("<Q", raw[:8])[0]
            i64 = struct.unpack("<q", raw[:8])[0]
            f64 = struct.unpack("<d", raw[:8])[0]
            u32x2 = list(struct.unpack("<2I", raw[:8]))
            out.append(f"[view: u64] {u64}")
            out.append(f"[view: i64] {i64}")
            out.append(f"[view: f64] {f64}")
            out.append(f"[view: u32_pair] {u32x2}")

        return "\n".join(out)

    def _objdump_pretty(self, fpath: str):
        cmd = ["llvm-objdump", "-d", "-l", "--no-show-raw-insn", fpath]
        res = subprocess.run(cmd, capture_output=True, text=True, check=True)
        return res.stdout

    def _objdump_raw(self, fpath: str):
        cmd = ["llvm-objdump", "-d", fpath]
        res = subprocess.run(cmd, capture_output=True, text=True, check=True)
        return res.stdout

    def _parse_comment_target(self, comment: str):
        if not comment:
            return None
        m = re.search(r"0x([0-9a-fA-F]+)", comment)
        if not m:
            return None
        return int(m.group(1), 16)

    def _extract_func_pretty(self, asm_text: str):
        header_pat = re.compile(r"^\s*([0-9a-fA-F]+)\s+<([^>]+)>:\s*$")
        insn_pat = re.compile(r"^\s*([0-9a-fA-F]+):\s*(.*?)\s*$")

        in_func = False
        func_start = None
        records = []

        for line in asm_text.splitlines():
            hm = header_pat.match(line)
            if hm:
                name = hm.group(2)
                if in_func:
                    break
                if name == self.func_name:
                    in_func = True
                    func_start = int(hm.group(1), 16)
                continue

            if not in_func:
                continue

            im = insn_pat.match(line.rstrip())
            if not im:
                continue

            addr = int(im.group(1), 16)
            body = im.group(2).rstrip()
            if not body.strip():
                continue

            text = body
            comment = ""
            if "#" in body:
                text, comment = body.split("#", 1)
                text = text.rstrip()
                comment = comment.strip()

            target_comment = self._parse_comment_target(comment)

            records.append({
                "addr": addr,
                "text": text,
                "comment": comment,
                "target_comment": target_comment,
                "size": None,
            })

        return func_start, records

    def _extract_func_raw_sizes(self, asm_text: str):
        header_pat = re.compile(r"^\s*([0-9a-fA-F]+)\s+<([^>]+)>:\s*$")
        insn_pat = re.compile(r"^\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)*)")

        in_func = False
        sizes = {}

        for line in asm_text.splitlines():
            hm = header_pat.match(line)
            if hm:
                name = hm.group(2)
                if in_func:
                    break
                if name == self.func_name:
                    in_func = True
                continue

            if not in_func:
                continue

            im = insn_pat.match(line.rstrip())
            if not im:
                continue

            addr = int(im.group(1), 16)
            raw_hex = im.group(2).strip()
            size = len(raw_hex.split()) if raw_hex else 0
            sizes[addr] = size

        return sizes

    def _merge_sizes(self, records, size_map):
        out = []
        for r in records:
            x = dict(r)
            x["size"] = size_map.get(r["addr"], 0)
            out.append(x)
        return out

    def _compute_rip_target(self, rec):
        text = rec["text"]
        m = re.search(r"([-+]?(?:0x[0-9a-fA-F]+|\d+))\((?:%?rip)\)", text)
        if not m:
            return None
        disp_s = m.group(1)
        disp = int(disp_s, 16) if disp_s.lower().startswith(("0x", "-0x")) else int(disp_s, 10)
        size = rec.get("size", 0)
        if size <= 0:
            return None
        return rec["addr"] + size + disp

    def _get_effective_target(self, rec):
        if rec["target_comment"] is not None:
            return rec["target_comment"]

        target = self._compute_rip_target(rec)
        if target is not None:
            return target

        return None

    def _build_bb_labels(self, records):
        addr_set = {r["addr"] for r in records}
        targets = []

        for r in records:
            if not is_branch_like_insn(r["text"]):
                continue
            m = re.search(r"\b0x([0-9a-fA-F]+)\b", r["text"])
            if not m:
                continue
            tgt = int(m.group(1), 16)
            if tgt in addr_set:
                targets.append(tgt)

        targets = sorted(set(targets))
        return {addr: f".LBB_{i}" for i, addr in enumerate(targets)}

    def _collect_constant_candidates(self, records):
        candidates = []
        seen = set()

        for rec in records:
            if is_control_flow_insn(rec["text"]):
                continue
            target = self._get_effective_target(rec)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_constant_section(sec["name"]):
                continue

            obj = self._get_const_object(sec["name"], sec["addr"], target)
            if obj is None:
                continue

            key = (sec["name"], obj["section_offset"])
            if key in seen:
                continue
            seen.add(key)

            candidates.append({
                "key": key,
                "target_addr": target,
                "section": sec["name"],
                "section_offset": obj["section_offset"],
                "obj": obj,
            })

        candidates.sort(key=lambda x: (x["target_addr"], x["section"], x["section_offset"]))
        return candidates

    def _build_const_map_and_slices(self, func_start: int, records):
        candidates = self._collect_constant_candidates(records)
        const_map = {}
        key_to_slice = {}

        for i, c in enumerate(candidates):
            name = f"CONST_{i}"
            const_map[c["key"]] = name
            key_to_slice[c["key"]] = {
                "const_name": name,
                "target_addr": c["target_addr"],
                "section": c["section"],
                "section_offset": c["section_offset"],
                "obj": c["obj"],
                "use_site_addr": None,
                "use_site_off": None,
            }

        for rec in records:
            if is_control_flow_insn(rec["text"]):
                continue
            target = self._get_effective_target(rec)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_constant_section(sec["name"]):
                continue

            obj = self._get_const_object(sec["name"], sec["addr"], target)
            if obj is None:
                continue

            key = (sec["name"], obj["section_offset"])
            if key not in key_to_slice:
                continue

            item = key_to_slice[key]
            if item["use_site_addr"] is None:
                item["use_site_addr"] = rec["addr"]
                item["use_site_off"] = rec["addr"] - func_start

        slices = [key_to_slice[k] for k in sorted(key_to_slice.keys(), key=lambda k: key_to_slice[k]["target_addr"])]
        return slices, const_map

    def _build_gv_map(self, records):
        candidates = []
        seen = set()

        for rec in records:
            if is_control_flow_insn(rec["text"]):
                continue
            target = self._get_effective_target(rec)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_global_like_section(sec["name"]):
                continue

            key = (sec["name"], target - sec["addr"])
            if key in seen:
                continue
            seen.add(key)

            candidates.append({
                "key": key,
                "target_addr": target,
            })

        candidates.sort(key=lambda x: x["target_addr"])
        gv_map = {}
        for i, c in enumerate(candidates):
            gv_map[c["key"]] = f"GV_{i}"
        return gv_map

    def _build_f_map(self, records, bb_label_map):
        targets = set()

        for rec in records:
            if not is_branch_like_insn(rec["text"]):
                continue
            m = re.search(r"\b0x([0-9a-fA-F]+)\b", rec["text"])
            if not m:
                continue
            tgt = int(m.group(1), 16)
            if tgt in bb_label_map:
                continue
            targets.add(tgt)

        f_map = {}
        for i, tgt in enumerate(sorted(targets)):
            f_map[tgt] = f"F_{i}"
        return f_map

    def _lookup_const_name_by_target(self, target, const_map):
        sec = self._addr_to_section(target)
        if sec is None or not is_constant_section(sec["name"]):
            return None

        obj = self._get_const_object(sec["name"], sec["addr"], target)
        if obj is None:
            return None

        key = (sec["name"], obj["section_offset"])
        return const_map.get(key)

    def _lookup_gv_name_by_target(self, target, gv_map):
        sec = self._addr_to_section(target)
        if sec is None or not is_global_like_section(sec["name"]):
            return None
        key = (sec["name"], target - sec["addr"])
        return gv_map.get(key)

    def _replace_operand_with_name(self, text: str, name: str):
        replaced = False

        new_text = re.sub(r"[-+]?(?:0x[0-9a-fA-F]+|\d+)\((?:%?rip)\)", name, text, count=1)
        if new_text != text:
            text = new_text
            replaced = True

        if "$" in text:
            newer = re.sub(r"\$0x[0-9a-fA-F]+", f"${name}", text, count=1)
            if newer == text:
                newer = re.sub(r"\$\d+", f"${name}", text, count=1)
            if newer != text:
                text = newer
                replaced = True

        if is_branch_like_insn(text) and not replaced:
            text = re.sub(r"\b0x([0-9a-fA-F]+)\b", name, text, count=1)

        return text

    def _symbolize_records(self, records, const_map, gv_map, f_map):
        out = []

        for rec in records:
            text = rec["text"]
            target = self._get_effective_target(rec)

            if target is not None and not is_control_flow_insn(text):
                cname = self._lookup_const_name_by_target(target, const_map)
                if cname is not None:
                    text = self._replace_operand_with_name(text, cname)
                else:
                    gvname = self._lookup_gv_name_by_target(target, gv_map)
                    if gvname is not None:
                        text = self._replace_operand_with_name(text, gvname)

            if is_branch_like_insn(text):
                m = re.search(r"\b0x([0-9a-fA-F]+)\b", text)
                if m:
                    tgt = int(m.group(1), 16)
                    if tgt in self.bb_label_map:
                        text = re.sub(r"\b0x([0-9a-fA-F]+)\b", self.bb_label_map[tgt], text, count=1)
                    elif tgt in f_map:
                        text = re.sub(r"\b0x([0-9a-fA-F]+)\b", f_map[tgt], text, count=1)

            text = re.sub(r"\s*<[^>]+>$", "", text)

            out.append({
                "addr": rec["addr"],
                "text": text,
            })

        return out

    def apply(self, fpath: str):
        if not os.path.exists(fpath):
            raise FileNotFoundError(fpath)

        self._load_sections(fpath)
        pretty = self._objdump_pretty(fpath)
        raw = self._objdump_raw(fpath)

        func_start, records = self._extract_func_pretty(pretty)
        if func_start is None:
            raise ValueError(f"cannot find {self.func_name} in {fpath}")

        size_map = self._extract_func_raw_sizes(raw)
        records = self._merge_sizes(records, size_map)

        self.bb_label_map = self._build_bb_labels(records)
        slices, const_map = self._build_const_map_and_slices(func_start, records)
        gv_map = self._build_gv_map(records)
        f_map = self._build_f_map(records, self.bb_label_map)
        records = self._symbolize_records(records, const_map, gv_map, f_map)

        lines = [self.func_name, ".LBB_start"]
        for rec in records:
            if rec["addr"] in self.bb_label_map:
                lines.append(self.bb_label_map[rec["addr"]] + ":")
            text = rec["text"]
            if ":" not in text:
                text = "\t" + text
            lines.append(text)

        self.asm = "\n".join(lines)

        if self.data_info:
            self.asm += "\nCONSTANT SLICES:\n"
            if not slices:
                self.asm += "[none]\n"
            else:
                for sl in slices:
                    self.asm += f"{sl['const_name']}:\n"
                    formatted = self._format_const_obj(sl["obj"])
                    for line in formatted.splitlines():
                        self.asm += f"    {line}\n"

        return self.asm


if __name__ == "__main__":
    import argparse
    from pdec.utils import simplify_asm

    parser = argparse.ArgumentParser()
    parser.add_argument("--inp", type=str, required=True)
    parser.add_argument("--out", type=str, required=True)
    parser.add_argument("--func", type=str, default="func0")
    args = parser.parse_args()

    def run_one(in_path: Path, out_path: Path):
        disasm = DisAssembler(data_info=True, func_name=args.func)
        asm = disasm.apply(str(in_path))
        asm = simplify_asm(asm)
        out_path.parent.mkdir(parents=True, exist_ok=True)
        with open(out_path, "w") as f:
            f.write(asm)

    inp = Path(args.inp)
    out = Path(args.out)

    if inp.is_dir():
        out.mkdir(parents=True, exist_ok=True)
        files = sorted(inp.glob("*.o"))
        ok = 0
        fail = 0
        for fp in files:
            op = out / f"{fp.stem}.s"
            try:
                run_one(fp, op)
                ok += 1
            except Exception as e:
                fail += 1
                print(f"[FAIL] {fp}: {e}")
        print(f"done: ok={ok}, fail={fail}")
    else:
        run_one(inp, out)