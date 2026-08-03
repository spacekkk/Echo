import os
import re
import struct
import subprocess
import tempfile
from pathlib import Path

from elftools.elf.elffile import ELFFile
from tqdm import tqdm

from pdec.func_isolation import FunctionIsolation


CONTROL_FLOW_PREFIXES = (
    "call", "callq",
    "jmp", "jmpq",
    "je", "jne", "jg", "jge", "jl", "jle",
    "ja", "jae", "jb", "jbe", "jo", "jno", "js", "jns",
    "jp", "jnp", "jz", "jnz",
    "jecxz", "jrcxz",
    "ret", "retq",
    "loop", "loope", "loopne",
)

BRANCH_LIKE_PREFIXES = tuple(
    op for op in CONTROL_FLOW_PREFIXES if not op.startswith("ret")
)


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


def get_mnemonic(text: str) -> str:
    words = text.strip().lower().split()
    if not words:
        return ""
    index = 0
    while (
        index + 1 < len(words)
        and words[index].rstrip(":") in (
            "bnd",
            "notrack",
            "rep",
            "repe",
            "repz",
            "repne",
            "repnz",
        )
    ):
        index += 1
    return words[index].rstrip(":")


def insn_kind(text: str) -> str:
    op = get_mnemonic(text)

    if op.startswith("ret"):
        return "ret"

    if op in BRANCH_LIKE_PREFIXES:
        return "branch"

    if op.startswith(BRANCH_LIKE_PREFIXES):
        return "branch"

    return "normal"


def is_branch_like_insn(text: str) -> bool:
    return insn_kind(text) == "branch"


def is_control_flow_insn(text: str) -> bool:
    return insn_kind(text) in ("branch", "ret")


def is_constant_section(sec_name: str) -> bool:
    return (
        sec_name == ".rodata"
        or sec_name.startswith(".rodata.")
        or sec_name == ".data.rel.ro"
        or sec_name.startswith(".data.rel.ro.")
    )


def is_addr_section(sec_name: str) -> bool:
    return (
        sec_name == ".data"
        or sec_name.startswith(".data.")
        or sec_name == ".bss"
        or sec_name.startswith(".bss.")
        or sec_name == ".got"
        or sec_name.startswith(".got.")
        or sec_name == ".data.rel"
        or sec_name.startswith(".data.rel.")
        or sec_name == ".data.rel.local"
        or sec_name.startswith(".data.rel.local.")
    )


class DisAssembler:
    def __init__(
        self,
        data_info: bool = True,
        func_name: str = "func0",
        infer_bound: bool = False,
        ghidra_root: str = "../../thirdparty/ghidra_11.4.2_PUBLIC",
        func_entry: int = None,
        func_ranges=None,
    ):
        self.data_info = data_info
        self.func_name = func_name
        self.infer_bound = infer_bound
        self.ghidra_root = Path(ghidra_root).expanduser().resolve()
        self.func_entry = func_entry
        self.func_ranges = list(func_ranges) if func_ranges else None

        self.sections = []
        self.section_bytes = {}
        self.asm = ""
        self.bb_label_map = {}
        self.inferred_func_name = None
        self.inferred_func_entry = None
        self.inferred_func_ranges = []
        self.elf_type = None

    def _same_symbol_name(self, sym_name: str) -> bool:
        return (
            sym_name == self.func_name
            or sym_name.startswith(self.func_name + "(")
        )

    def _load_sections(self, fpath: str):
        self.sections = []
        self.section_bytes = {}

        with open(fpath, "rb") as f:
            elf = ELFFile(f)
            self.elf_type = elf["e_type"]

            for index, sec in enumerate(elf.iter_sections()):
                size = int(sec["sh_size"])
                if size == 0:
                    continue

                name = sec.name
                addr = int(sec["sh_addr"])
                end = addr + size

                self.sections.append({
                    "index": index,
                    "name": name,
                    "addr": addr,
                    "end": end,
                    "size": size,
                    "executable": bool(int(sec["sh_flags"]) & 0x4),
                })

                try:
                    self.section_bytes[name] = sec.data()
                except Exception:
                    pass

    def _function_isolation(self):
        return FunctionIsolation(
            ghidra_root=str(self.ghidra_root),
            func_name=self.func_name,
            func_entry=self.func_entry,
        )

    def _infer_func_ranges_with_ghidra(self, fpath: str):
        return self._function_isolation().infer_func_ranges(fpath)

    def discover_functions(self, fpath: str):
        functions = self._function_isolation().discover_functions(fpath)
        return self._merge_discovered_functions(fpath, functions)

    def decompile_function(
        self,
        fpath: str,
        func_name: str,
        func_entry: int,
    ) -> str:
        return FunctionIsolation(
            ghidra_root=str(self.ghidra_root),
        ).decompile_function(
            fpath,
            func_name,
            func_entry,
        )

    def decompile_functions(self, fpath: str, functions, timeout: int = None):
        return FunctionIsolation(
            ghidra_root=str(self.ghidra_root),
        ).decompile_functions(
            fpath,
            functions,
            timeout=timeout,
        )

    def _addr_to_section(self, addr: int):
        for sec in self.sections:
            if sec["addr"] <= addr < sec["end"]:
                return sec
        return None

    def _section_by_index(self, index: int):
        for sec in self.sections:
            if sec["index"] == index:
                return sec
        return None

    def _collect_func_symbols(self, fpath: str):
        funcs = []

        with open(fpath, "rb") as f:
            elf = ELFFile(f)

            for symtab in elf.iter_sections():
                if symtab["sh_type"] not in ("SHT_SYMTAB", "SHT_DYNSYM"):
                    continue

                for sym in symtab.iter_symbols():
                    try:
                        if sym["st_info"]["type"] != "STT_FUNC":
                            continue
                    except Exception:
                        continue

                    name = sym.name
                    if not name:
                        continue

                    shndx = sym["st_shndx"]
                    if not isinstance(shndx, int):
                        continue

                    start = int(sym["st_value"])
                    size = int(sym["st_size"])

                    sec = self._section_by_index(shndx)
                    if sec is None:
                        continue

                    funcs.append({
                        "name": name,
                        "start": start,
                        "size": size,
                        "end": start + size if size > 0 else None,
                        "section_index": shndx,
                        "section_name": sec["name"],
                        "section_end": sec["end"],
                    })

        funcs.sort(
            key=lambda item: (
                item["section_index"],
                item["start"],
                item["name"],
            )
        )
        return funcs

    def _executable_section_ranges(self):
        return [
            (sec["addr"], sec["end"])
            for sec in self.sections
            if sec.get("executable")
        ]

    @staticmethod
    def _range_is_executable(start: int, end: int, exec_ranges) -> bool:
        return any(
            section_start <= start < end <= section_end
            for section_start, section_end in exec_ranges
        )

    def _merge_discovered_functions(self, fpath: str, functions):
        """
        Reconcile Ghidra recovery with authoritative ELF information.

        Ghidra is still needed for stripped binaries and split function
        bodies.  When a defined, sized ELF function is available, however,
        its name and extent are more reliable than heuristic recovery.
        """
        self._load_sections(fpath)
        if self.elf_type == "ET_REL":
            functions = [dict(fn) for fn in functions if fn["ranges"]]
            functions.sort(key=lambda fn: (fn["entry"], fn["name"]))
            return functions

        exec_ranges = self._executable_section_ranges()
        merged_by_entry = {}

        for fn in functions:
            ranges = [
                (start, end)
                for start, end in fn["ranges"]
                if self._range_is_executable(start, end, exec_ranges)
            ]
            if not ranges:
                continue

            item = dict(fn)
            item["ranges"] = ranges
            item["size"] = sum(end - start for start, end in ranges)
            merged_by_entry[item["entry"]] = item

        for symbol in self._collect_func_symbols(fpath):
            start = symbol["start"]
            end = symbol["end"]
            existing = merged_by_entry.get(start)

            if existing is not None:
                existing["name"] = (
                    self._normalize_function_symbol_name(symbol["name"])
                    or symbol["name"]
                )
                if end is not None and end > start:
                    existing["ranges"] = [(start, end)]
                    existing["size"] = end - start
                    existing["boundary_source"] = "elf"
                else:
                    existing["boundary_source"] = "ghidra"
                continue

            if (
                end is None
                or end <= start
                or not self._range_is_executable(
                    start,
                    end,
                    exec_ranges,
                )
            ):
                continue

            merged_by_entry[start] = {
                "name": (
                    self._normalize_function_symbol_name(symbol["name"])
                    or symbol["name"]
                ),
                "entry": start,
                "size": end - start,
                "is_thunk": False,
                "ranges": [(start, end)],
                "boundary_source": "elf",
            }

        merged = list(merged_by_entry.values())
        merged.sort(key=lambda fn: (fn["entry"], fn["name"]))
        return merged

    def _get_func_range(self, fpath: str):
        funcs = self._collect_func_symbols(fpath)
        matches = [
            fn for fn in funcs if self._same_symbol_name(fn["name"])
        ]

        if not matches:
            return None, None

        sized = [fn for fn in matches if fn["size"] > 0]
        if sized:
            sized.sort(key=lambda item: (item["size"], item["start"]))
            target = sized[0]
            return target["start"], target["end"]

        target = sorted(matches, key=lambda item: item["start"])[0]
        start = target["start"]

        later = [
            fn["start"]
            for fn in funcs
            if (
                fn["section_index"] == target["section_index"]
                and fn["start"] > start
            )
        ]

        if later:
            return start, min(later)

        return start, target["section_end"]

    @staticmethod
    def _addr_in_ranges(addr: int, ranges) -> bool:
        return any(start <= addr < end for start, end in ranges)

    def _get_cst_width(self, sec_name: str):
        match = re.fullmatch(r"\.rodata\.cst(\d+)", sec_name)
        if not match:
            return None

        bits = int(match.group(1))
        return bits // 8 if bits % 8 == 0 else None

    def _get_const_object(
        self,
        sec_name: str,
        sec_addr: int,
        target_addr: int,
    ):
        data = self.section_bytes.get(sec_name)
        if data is None:
            return None

        sec_off = target_addr - sec_addr
        if sec_off < 0 or sec_off >= len(data):
            return None

        tail = data[sec_off:]

        if sec_name.startswith(".rodata.str"):
            value = try_decode_c_string(tail)
            if value is None:
                return None

            nul = data.find(b"\x00", sec_off)
            if nul == -1:
                return None

            return {
                "kind": "str",
                "section_offset": sec_off,
                "raw": data[sec_off:nul + 1],
                "str": value,
            }

        if (
            sec_name == ".rodata"
            or sec_name.startswith(".data.rel.ro")
        ):
            value = try_decode_c_string(tail)
            if value is not None and len(value) >= 4:
                nul = data.find(b"\x00", sec_off)
                if nul != -1:
                    return {
                        "kind": "str",
                        "section_offset": sec_off,
                        "raw": data[sec_off:nul + 1],
                        "str": value,
                    }

        cst_width = self._get_cst_width(sec_name)
        if cst_width is not None:
            base = (sec_off // cst_width) * cst_width
            return {
                "kind": "cst",
                "section_offset": base,
                "raw": data[base:min(len(data), base + cst_width)],
            }

        remain = len(data) - sec_off
        width = 8 if remain >= 8 else 4 if remain >= 4 else remain

        return {
            "kind": "cst",
            "section_offset": sec_off,
            "raw": data[sec_off:sec_off + width],
        }

    def _format_const_obj(self, obj: dict):
        raw = obj["raw"]
        output = []

        if obj["kind"] == "str":
            return f"[str] {obj['str']!r}"

        if len(raw) >= 4:
            output.append(f"[u32] {struct.unpack('<I', raw[:4])[0]}")
            output.append(f"[i32] {struct.unpack('<i', raw[:4])[0]}")
            output.append(f"[f32] {struct.unpack('<f', raw[:4])[0]}")

        if len(raw) >= 8:
            output.append(f"[u64] {struct.unpack('<Q', raw[:8])[0]}")
            output.append(f"[i64] {struct.unpack('<q', raw[:8])[0]}")
            output.append(f"[f64] {struct.unpack('<d', raw[:8])[0]}")
            output.append(
                f"[u32_pair] {list(struct.unpack('<2I', raw[:8]))}"
            )

        return "\n".join(output)

    def _objdump_pretty(self, fpath: str):
        cmd = [
            "llvm-objdump",
            "-d",
            "-l",
            "--no-show-raw-insn",
            fpath,
        ]
        return subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            check=True,
        ).stdout

    def _objdump_raw(self, fpath: str):
        cmd = ["llvm-objdump", "-d", fpath]
        return subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            check=True,
        ).stdout

    def _parse_comment_target(self, comment: str):
        if not comment:
            return None

        match = re.search(r"0x([0-9a-fA-F]+)", comment)
        return int(match.group(1), 16) if match else None

    @staticmethod
    def _normalize_function_symbol_name(name: str):
        """
        Normalize an ELF/objdump function symbol.
    
        External symbols such as memcpy and free are preserved.
    
        Synthetic benchmark functions other than func0, such as func1,
        func2, func1.constprop.0, and func2.isra.1, are treated as unknown
        functions and will later be represented as F_0, F_1, etc.
        """
        name = name.strip()
        if not name:
            return None
    
        name = re.sub(r"@(?:plt|PLT)$", "", name)
        name = re.sub(r"@@?[^+\-\s]+", "", name)
    
        if name.startswith(".") or name.startswith("_GLOBAL_OFFSET_TABLE_"):
            return None
    
        # Keep func0, including compiler-generated variants of func0.
        # Hide func1, func2, ... and their compiler-generated variants.
        match = re.fullmatch(r"(func\d+)(?:[.$].*)?", name)
        if match and match.group(1) != "func0":
            return None
    
        return name or None

    def _parse_function_symbol_hint(self, text: str):
        match = re.search(r"<([^>]+)>\s*$", text)
        if not match:
            return None
        return self._normalize_function_symbol_name(match.group(1))

    def _parse_pretty_records(self, asm_text: str):
        insn_pattern = re.compile(
            r"^\s*([0-9a-fA-F]+):\s*(.*?)\s*$"
        )
        section_pattern = re.compile(r"^Disassembly of section (.+):$")
        records = []
        section_name = None

        for line in asm_text.splitlines():
            section_match = section_pattern.match(line.strip())
            if section_match:
                section_name = section_match.group(1)
                continue

            match = insn_pattern.match(line.rstrip())
            if not match:
                continue

            addr = int(match.group(1), 16)
            body = match.group(2).rstrip()

            if not body.strip():
                continue

            text = body
            comment = ""

            if "#" in body:
                text, comment = body.split("#", 1)
                text = text.rstrip()
                comment = comment.strip()

            records.append({
                "addr": addr,
                "text": text,
                "comment": comment,
                "target_comment": self._parse_comment_target(comment),
                "function_symbol": (
                    self._parse_function_symbol_hint(text)
                    or self._parse_function_symbol_hint(comment)
                ),
                "section": section_name,
                "size": 0,
            })

        return records

    def _extract_func_pretty_by_range(
        self,
        asm_text: str,
        func_start: int,
        func_end: int,
    ):
        return [
            record
            for record in self._parse_pretty_records(asm_text)
            if func_start <= record["addr"] < func_end
        ]

    def _extract_func_pretty_by_ranges(
        self,
        asm_text: str,
        func_ranges,
    ):
        return [
            record
            for record in self._parse_pretty_records(asm_text)
            if self._addr_in_ranges(record["addr"], func_ranges)
        ]

    def _extract_func_pretty_by_header_fallback(self, asm_text: str):
        header_pattern = re.compile(
            r"^\s*([0-9a-fA-F]+)\s+<([^>]+)>:\s*$"
        )
        insn_pattern = re.compile(
            r"^\s*([0-9a-fA-F]+):\s*(.*?)\s*$"
        )

        in_func = False
        func_start = None
        records = []

        for line in asm_text.splitlines():
            header_match = header_pattern.match(line)

            if header_match:
                name = header_match.group(2)

                if in_func:
                    break

                if self._same_symbol_name(name):
                    in_func = True
                    func_start = int(header_match.group(1), 16)

                continue

            if not in_func:
                continue

            insn_match = insn_pattern.match(line.rstrip())
            if not insn_match:
                continue

            addr = int(insn_match.group(1), 16)
            body = insn_match.group(2).rstrip()

            if not body.strip():
                continue

            text = body
            comment = ""

            if "#" in body:
                text, comment = body.split("#", 1)
                text = text.rstrip()
                comment = comment.strip()

            records.append({
                "addr": addr,
                "text": text,
                "comment": comment,
                "target_comment": self._parse_comment_target(comment),
                "function_symbol": (
                    self._parse_function_symbol_hint(text)
                    or self._parse_function_symbol_hint(comment)
                ),
                "section": None,
                "size": 0,
            })

        return func_start, records

    def _extract_raw_sizes_all(self, asm_text: str):
        insn_pattern = re.compile(
            r"^\s*([0-9a-fA-F]+):\s*"
            r"((?:[0-9a-fA-F]{2}\s+)*)"
        )
        sizes = {}

        for line in asm_text.splitlines():
            match = insn_pattern.match(line.rstrip())
            if not match:
                continue

            addr = int(match.group(1), 16)
            raw_hex = match.group(2).strip()
            sizes[addr] = len(raw_hex.split()) if raw_hex else 0

        return sizes

    def _merge_sizes(self, records, size_map):
        output = []

        for record in records:
            item = dict(record)
            item["size"] = size_map.get(
                record.get("elf_addr", record["addr"]),
                0,
            )
            output.append(item)

        return output

    def _collect_relocation_function_names(self, fpath: str):
        """
        Map relocation sites to their ELF symbol names.

        This is what recovers names in relocatable objects, where objdump can
        only render an unresolved call as (for example) ``callq 0x22``.  The
        relocation at the call operand still names ``memcpy`` or ``free``.
        """
        reloc_names = {}
        section_functions = {}
        for function in self._collect_func_symbols(fpath):
            section_functions.setdefault(
                function["section_index"],
                [],
            ).append(function)

        with open(fpath, "rb") as f:
            elf = ELFFile(f)
            is_relocatable = elf["e_type"] == "ET_REL"

            for reloc_sec in elf.iter_sections():
                if reloc_sec["sh_type"] not in ("SHT_REL", "SHT_RELA"):
                    continue

                try:
                    target_sec = elf.get_section(reloc_sec["sh_info"])
                    symtab = elf.get_section(reloc_sec["sh_link"])
                except Exception:
                    continue

                if target_sec is None or symtab is None:
                    continue

                target_base = int(target_sec["sh_addr"])

                for reloc in reloc_sec.iter_relocations():
                    symbol_index = int(reloc["r_info_sym"])
                    if symbol_index == 0:
                        continue

                    try:
                        symbol = symtab.get_symbol(symbol_index)
                    except Exception:
                        continue

                    try:
                        symbol_type = symbol["st_info"]["type"]
                    except Exception:
                        symbol_type = None

                    if symbol_type == "STT_SECTION":
                        section_index = symbol["st_shndx"]
                        candidates = section_functions.get(
                            section_index,
                            (),
                        )
                        if len(candidates) != 1:
                            continue
                        name = self._normalize_function_symbol_name(
                            candidates[0]["name"]
                        )
                    elif symbol_type in (
                        "STT_FUNC",
                        "STT_GNU_IFUNC",
                        "STT_NOTYPE",
                    ):
                        name = self._normalize_function_symbol_name(
                            symbol.name
                        )
                    else:
                        continue
                    if not name:
                        continue

                    reloc_addr = int(reloc["r_offset"])
                    if is_relocatable:
                        reloc_addr += target_base
                    reloc_names.setdefault(reloc_addr, []).append(name)

        return reloc_names

    @staticmethod
    def _relocation_function_for_record(record, reloc_names):
        size = record.get("size", 0)
        if size <= 0:
            return None

        record_addr = record.get("elf_addr", record["addr"])
        names = []
        for addr in range(record_addr, record_addr + size):
            names.extend(reloc_names.get(addr, ()))

        unique_names = list(dict.fromkeys(names))
        if len(unique_names) == 1:
            return unique_names[0]
        return None

    @staticmethod
    def _relocation_function_for_target(target, reloc_names):
        if target is None:
            return None
        unique_names = list(dict.fromkeys(reloc_names.get(target, ())))
        if len(unique_names) == 1:
            return unique_names[0]
        return None

    def _build_linkage_function_map(self, records, reloc_names):
        """
        Resolve PLT/linkage stub addresses through their GOT relocations.

        A direct call usually targets the PLT stub, while the symbol-bearing
        dynamic relocation lives at the GOT slot referenced by that stub.
        """
        linkage_names = {}
        for index, record in enumerate(records):
            if not is_branch_like_insn(record["text"]):
                continue

            name = (
                self._relocation_function_for_record(record, reloc_names)
                or self._relocation_function_for_target(
                    self._get_effective_target(record),
                    reloc_names,
                )
            )
            if name:
                linkage_names[record["addr"]] = name
                # CET-enabled PLT slots begin with endbr64/endbr32, while the
                # symbol-bearing indirect jump is the following instruction.
                if index:
                    previous = records[index - 1]
                    if (
                        previous["addr"] + previous.get("size", 0)
                        == record["addr"]
                        and get_mnemonic(previous["text"])
                        in ("endbr64", "endbr32")
                    ):
                        linkage_names[previous["addr"]] = name
        return linkage_names

    def _compute_rip_target(self, record):
        match = re.search(
            r"([-+]?(?:0x[0-9a-fA-F]+|\d+))"
            r"\((?:%?rip)\)",
            record["text"],
        )

        if not match or record["size"] <= 0:
            return None

        displacement_text = match.group(1)
        displacement = (
            int(displacement_text, 16)
            if "0x" in displacement_text.lower()
            else int(displacement_text, 10)
        )

        return record["addr"] + record["size"] + displacement

    def _get_effective_target(self, record):
        if record["target_comment"] is not None:
            return record["target_comment"]
        return self._compute_rip_target(record)

    def _build_bb_labels(self, records, reloc_names=None):
        addr_set = {record["addr"] for record in records}
        targets = set()
        reloc_names = reloc_names or {}

        for record in records:
            if not is_branch_like_insn(record["text"]):
                continue
            if self._relocation_function_for_record(record, reloc_names):
                continue

            match = re.search(
                r"\b0x([0-9a-fA-F]+)\b",
                record["text"],
            )
            if not match:
                continue

            target = int(match.group(1), 16)
            if target in addr_set:
                targets.add(target)

        return {
            addr: f".LBB_{index}"
            for index, addr in enumerate(sorted(targets))
        }

    def _collect_constant_candidates(self, records):
        candidates = []
        seen = set()

        for record in records:
            if is_control_flow_insn(record["text"]):
                continue

            target = self._get_effective_target(record)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_constant_section(sec["name"]):
                continue

            obj = self._get_const_object(
                sec["name"],
                sec["addr"],
                target,
            )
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

        candidates.sort(
            key=lambda item: (
                item["target_addr"],
                item["section"],
                item["section_offset"],
            )
        )
        return candidates

    def _build_const_map_and_slices(self, func_start: int, records):
        candidates = self._collect_constant_candidates(records)
        const_map = {}
        key_to_slice = {}

        for index, candidate in enumerate(candidates):
            name = f"CONST_{index}"
            key = candidate["key"]

            const_map[key] = name
            key_to_slice[key] = {
                "const_name": name,
                "target_addr": candidate["target_addr"],
                "section": candidate["section"],
                "section_offset": candidate["section_offset"],
                "obj": candidate["obj"],
                "use_site_addr": None,
                "use_site_off": None,
            }

        for record in records:
            if is_control_flow_insn(record["text"]):
                continue

            target = self._get_effective_target(record)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_constant_section(sec["name"]):
                continue

            obj = self._get_const_object(
                sec["name"],
                sec["addr"],
                target,
            )
            if obj is None:
                continue

            key = (sec["name"], obj["section_offset"])

            if (
                key in key_to_slice
                and key_to_slice[key]["use_site_addr"] is None
            ):
                key_to_slice[key]["use_site_addr"] = record["addr"]
                key_to_slice[key]["use_site_off"] = (
                    record["addr"] - func_start
                )

        slices = sorted(
            key_to_slice.values(),
            key=lambda item: item["target_addr"],
        )
        return slices, const_map

    def _build_addr_map_and_slices(self, records):
        candidates = []
        seen = set()

        for record in records:
            if is_control_flow_insn(record["text"]):
                continue

            target = self._get_effective_target(record)
            if target is None:
                continue

            sec = self._addr_to_section(target)
            if sec is None or not is_addr_section(sec["name"]):
                continue

            offset = target - sec["addr"]
            key = (sec["name"], offset)

            if key in seen:
                continue

            seen.add(key)

            candidates.append({
                "key": key,
                "target_addr": target,
                "section": sec["name"],
                "section_offset": offset,
            })

        candidates.sort(
            key=lambda item: (
                item["target_addr"],
                item["section"],
                item["section_offset"],
            )
        )

        addr_map = {}
        addr_slices = []

        for index, candidate in enumerate(candidates):
            name = f"ADDR_{index}"
            key = candidate["key"]

            addr_map[key] = name
            addr_slices.append({
                "addr_name": name,
                "target_addr": candidate["target_addr"],
                "section": candidate["section"],
                "section_offset": candidate["section_offset"],
                "relative_expr": (
                    f"{candidate['section']} + "
                    f"0x{candidate['section_offset']:x}"
                ),
            })

        return addr_slices, addr_map

    def _build_f_map(self, records, bb_label_map):
        targets = set()

        for record in records:
            if not is_branch_like_insn(record["text"]):
                continue

            match = re.search(
                r"\b0x([0-9a-fA-F]+)\b",
                record["text"],
            )
            if not match:
                continue

            target = int(match.group(1), 16)
            if target not in bb_label_map:
                targets.add(target)

        return {
            target: f"F_{index}"
            for index, target in enumerate(sorted(targets))
        }

    def _lookup_const_name_by_target(self, target, const_map):
        sec = self._addr_to_section(target)
        if sec is None or not is_constant_section(sec["name"]):
            return None

        obj = self._get_const_object(
            sec["name"],
            sec["addr"],
            target,
        )
        if obj is None:
            return None

        return const_map.get(
            (sec["name"], obj["section_offset"])
        )

    def _lookup_addr_name_by_target(self, target, addr_map):
        sec = self._addr_to_section(target)
        if sec is None or not is_addr_section(sec["name"]):
            return None

        return addr_map.get(
            (sec["name"], target - sec["addr"])
        )

    def _replace_operand_with_name(self, text: str, name: str):
        original = text

        text = re.sub(
            r"(?:[-+]?(?:0x[0-9a-fA-F]+|\d+))?"
            r"\((?:%?rip)\)",
            name,
            text,
            count=1,
        )
        if text != original:
            return text

        newer = re.sub(
            r"\$0x[0-9a-fA-F]+",
            f"${name}",
            text,
            count=1,
        )
        if newer == text:
            newer = re.sub(
                r"\$\d+",
                f"${name}",
                text,
                count=1,
            )

        if newer != text:
            return newer

        if is_branch_like_insn(text):
            newer = re.sub(
                r"\b0x([0-9a-fA-F]+)\b",
                name,
                text,
                count=1,
            )
            if newer != text:
                return newer

        return text

    def _symbolize_records(
        self,
        records,
        const_map,
        addr_map,
        f_map,
        reloc_names,
        linkage_names,
    ):
        output = []

        for record in records:
            text = record["text"]
            target = self._get_effective_target(record)

            if (
                target is not None
                and not is_control_flow_insn(text)
            ):
                const_name = self._lookup_const_name_by_target(
                    target,
                    const_map,
                )

                if const_name is not None:
                    text = self._replace_operand_with_name(
                        text,
                        const_name,
                    )
                else:
                    addr_name = self._lookup_addr_name_by_target(
                        target,
                        addr_map,
                    )
                    if addr_name is not None:
                        text = self._replace_operand_with_name(
                            text,
                            addr_name,
                        )

            if is_branch_like_insn(text):
                match = re.search(
                    r"\b0x([0-9a-fA-F]+)\b",
                    text,
                )
                direct_target = (
                    int(match.group(1), 16)
                    if match is not None
                    else None
                )
                target = (
                    record["target_comment"]
                    if record["target_comment"] is not None
                    else direct_target
                )

                if target is not None and target in self.bb_label_map:
                    text = self._replace_operand_with_name(
                        text,
                        self.bb_label_map[target],
                    )
                else:
                    function_name = (
                        self._relocation_function_for_record(
                            record,
                            reloc_names,
                        )
                        or self._relocation_function_for_target(
                            target,
                            reloc_names,
                        )
                        or linkage_names.get(target)
                        or record.get("function_symbol")
                        or (
                            f_map.get(target)
                            if target is not None
                            else None
                        )
                    )

                    if function_name is not None:
                        text = self._replace_operand_with_name(
                            text,
                            function_name,
                        )

            text = re.sub(r"\s*<[^>]+>$", "", text)

            output.append({
                "addr": record["addr"],
                "text": text,
            })

        return output

    def apply(self, fpath: str):
        if not os.path.exists(fpath):
            raise FileNotFoundError(fpath)

        self._load_sections(fpath)

        pretty = self._objdump_pretty(fpath)
        raw = self._objdump_raw(fpath)

        func_start = None
        func_end = None

        if self.infer_bound:
            if self.func_ranges:
                func_entry = (
                    self.func_entry
                    if self.func_entry is not None
                    else self.func_ranges[0][0]
                )
                func_ranges = self.func_ranges
                inferred_name = self.func_name
            else:
                (
                    func_entry,
                    func_ranges,
                    inferred_name,
                ) = self._infer_func_ranges_with_ghidra(fpath)

            self.inferred_func_entry = func_entry
            self.inferred_func_ranges = func_ranges
            self.inferred_func_name = inferred_name

            func_start = func_entry
            if self.elf_type == "ET_REL" and self.func_ranges:
                relative_start, records = (
                    self._extract_func_pretty_by_header_fallback(pretty)
                )
                if relative_start is not None:
                    adjusted = []
                    for record in records:
                        item = dict(record)
                        item["elf_addr"] = record["addr"]
                        item["addr"] = (
                            func_entry
                            + record["addr"]
                            - relative_start
                        )
                        if self._addr_in_ranges(
                            item["addr"],
                            func_ranges,
                        ):
                            adjusted.append(item)
                    records = adjusted
                else:
                    records = self._extract_func_pretty_by_ranges(
                        pretty,
                        func_ranges,
                    )
            else:
                records = self._extract_func_pretty_by_ranges(
                    pretty,
                    func_ranges,
                )
        else:
            self.inferred_func_entry = None
            self.inferred_func_ranges = []
            self.inferred_func_name = None

            func_start, func_end = self._get_func_range(fpath)

            if (
                func_start is not None
                and func_end is not None
                and func_end > func_start
            ):
                records = self._extract_func_pretty_by_range(
                    pretty,
                    func_start,
                    func_end,
                )
            else:
                (
                    func_start,
                    records,
                ) = self._extract_func_pretty_by_header_fallback(
                    pretty
                )

        if func_start is None:
            raise ValueError(
                f"cannot find {self.func_name} in {fpath}"
            )

        if not records:
            if self.infer_bound:
                range_text = ", ".join(
                    f"{start:#x}-{end:#x}"
                    for start, end in self.inferred_func_ranges
                )
                source = "Ghidra function-body ranges"
            else:
                range_text = (
                    f"{func_start:#x}-{func_end:#x}"
                    if func_end is not None
                    else f"{func_start:#x}-unknown"
                )
                source = "ELF symbols/objdump header"

            raise ValueError(
                "cannot extract instructions for "
                f"{self.func_name} in {fpath}; "
                f"boundary_source={source}, "
                f"ranges={range_text}"
            )

        records.sort(key=lambda item: item["addr"])

        size_map = self._extract_raw_sizes_all(raw)
        records = self._merge_sizes(records, size_map)
        records = [
            record
            for record in records
            if not (
                record["addr"] == func_start
                and get_mnemonic(record["text"])
                in ("endbr64", "endbr32")
            )
        ]

        reloc_names = self._collect_relocation_function_names(fpath)
        all_records = self._merge_sizes(
            self._parse_pretty_records(pretty),
            size_map,
        )
        linkage_names = self._build_linkage_function_map(
            all_records,
            reloc_names,
        )
        self.bb_label_map = self._build_bb_labels(
            records,
            reloc_names,
        )

        const_slices, const_map = (
            self._build_const_map_and_slices(
                func_start,
                records,
            )
        )
        addr_slices, addr_map = (
            self._build_addr_map_and_slices(records)
        )
        f_map = self._build_f_map(
            records,
            self.bb_label_map,
        )
        records = self._symbolize_records(
            records,
            const_map,
            addr_map,
            f_map,
            reloc_names,
            linkage_names,
        )

        output_func_name = (
            self.inferred_func_name
            if self.infer_bound and self.inferred_func_name
            else self.func_name
        )

        lines = [output_func_name, ".LBB_start"]

        for record in records:
            if record["addr"] in self.bb_label_map:
                lines.append(
                    self.bb_label_map[record["addr"]] + ":"
                )

            text = record["text"]

            if ":" not in text:
                text = "\t" + text

            lines.append(text)

        self.asm = "\n".join(lines)

        if self.data_info:
            self.asm += "\n\nCONSTANT VIEWS:\n"

            if const_slices:
                for const_slice in const_slices:
                    self.asm += (
                        f"{const_slice['const_name']}:\n"
                    )
                    for line in self._format_const_obj(
                        const_slice["obj"]
                    ).splitlines():
                        self.asm += f"    {line}\n"
            else:
                self.asm += "[none]\n"

            self.asm += "\nADDRESS VIEWS:\n"

            if addr_slices:
                for addr_slice in addr_slices:
                    self.asm += (
                        f"{addr_slice['addr_name']}: "
                        f"{addr_slice['relative_expr']}\n"
                    )
            else:
                self.asm += "[none]\n"

        return self.asm


def main():
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument("--inp", type=str, required=True)
    parser.add_argument("--out", type=str, required=True)
    parser.add_argument("--func", type=str, default="func0")
    parser.add_argument(
        "--infer_bound",
        action="store_true",
        help=(
            "Ignore ELF function size and use Ghidra's recovered "
            "function-body ranges for the named function."
        ),
    )
    parser.add_argument(
        "--ghidra-root",
        type=str,
        default="../../thirdparty/ghidra_11.4.2_PUBLIC",
        help="Path to the Ghidra installation root.",
    )
    args = parser.parse_args()

    def run_one(in_path: Path, out_path: Path):
        disasm = DisAssembler(
            data_info=True,
            func_name=args.func,
            infer_bound=args.infer_bound,
            ghidra_root=args.ghidra_root,
        )
        asm = disasm.apply(str(in_path))

        out_path.parent.mkdir(parents=True, exist_ok=True)

        with open(out_path, "w", encoding="utf-8") as f:
            f.write(asm)

    inp = Path(args.inp)
    out = Path(args.out)

    if inp.is_dir():
        out.mkdir(parents=True, exist_ok=True)
        files = sorted(inp.glob("*.o"))

        ok = 0
        fail = 0

        for fp in tqdm(files):
            output_path = out / f"{fp.stem}.s"

            try:
                run_one(fp, output_path)
                ok += 1
            except Exception as exc:
                fail += 1
                print(f"[FAIL] {fp}: {exc}")

        print(f"done: ok={ok}, fail={fail}")
    else:
        run_one(inp, out)


if __name__ == "__main__":
    main()
