import os
import re
import subprocess
from pdec.utils import *
import struct
from elftools.elf.elffile import ELFFile


def parse_c_strings_N(data: bytes, width: int):
    """
    Parse null-terminated strings with element width = N bytes.
    width = 1, 2, 4
    """
    strings = []
    buf = bytearray()
    def flush_buf():
        nonlocal buf
        if not buf:
            return
        try:
            if width == 1:
                s = buf.decode("utf-8")
            elif width == 2:
                s = buf.decode("utf-16-le")
            elif width == 4:
                s = buf.decode("utf-32-le")
            else:
                s = repr(bytes(buf))
        except UnicodeDecodeError:
            s = repr(bytes(buf))
        strings.append(s)
        buf.clear()
    for i in range(0, len(data), width):
        chunk = data[i:i + width]
        if len(chunk) < width:
            break
        if chunk == b"\x00" * width:
            flush_buf()
        else:
            buf.extend(chunk)
    # flush tail
    flush_buf()
    return strings


class DisAssembler:
    def __init__(self, data_info: bool = True):
        self.data_info = data_info

    def gen_data_info(self, fpath: str):
        info = {".rodata": ""}
        with open(fpath, "rb") as f:
            elf = ELFFile(f)
            for section in elf.iter_sections():
                name = section.name
                data = section.data()
                # ---------- string sections (.rodata.strN.M) ----------
                m = re.match(r"\.rodata\.str(\d+)\.\d+", name)
                if m:
                    data = section.data()
                    width = int(m.group(1))
                    info[".rodata"] += f"\n[{name}]\n"
                    strs = parse_c_strings_N(data, width)
                    info[".rodata"] += f"[c_strings_{width * 8}bit]\n"
                    for i, s in enumerate(strs):
                        info[".rodata"] += f"{i}: {s}\n"
                elif re.match(r"\.rodata\.cst\d+", name):
                # ---------- constant sections (.rodata.cst*) ----------
                    info[".rodata"] += f"\n[{name}]\n"
                    info[".rodata"] += str(list(data)) + "\n"
                    # ---------- cst4 ----------
                    if name == ".rodata.cst4":
                        n = len(data) // 4
                        if n > 0:
                            ints = list(struct.unpack(f"<{n}i", data[: n * 4]))
                            uints = list(struct.unpack(f"<{n}I", data[: n * 4]))
                            floats = list(struct.unpack(f"<{n}f", data[: n * 4]))
                            info[".rodata"] += "    [view: int32] " + str(ints) + "\n"
                            info[".rodata"] += "    [view: uint32] " + str(uints) + "\n"
                            info[".rodata"] += "    [view: float] " + str(floats) + "\n"
                    # ---------- cst8 ----------
                    elif name == ".rodata.cst8":
                        n = len(data) // 8
                        if n > 0:
                            ints = list(struct.unpack(f"<{n}q", data[: n * 8]))
                            uints = list(struct.unpack(f"<{n}Q", data[: n * 8]))
                            doubles = list(struct.unpack(f"<{n}d", data[: n * 8]))
                            info[".rodata"] += "    [view: int64] " + str(ints) + "\n"
                            info[".rodata"] += "    [view: uint64] " + str(uints) + "\n"
                            info[".rodata"] += "    [view: double] " + str(doubles) + "\n"
                    # ---------- other cst (fallback) ----------
                elif ".rodata" in name:
                    info[".rodata"] += f"\n[{name}]\n"
                    info[".rodata"] += str(data) + "\n"
        return info

    def apply(self, fpath: str):
        if not fpath.endswith(".o"):
            raise ValueError(f"{fpath} should end with .o")
        if not os.path.exists(fpath):
            raise FileNotFoundError(fpath)
        cmd = ["llvm-objdump", "-d", "-l", "--symbolize-operands", "--no-show-raw-insn", fpath]
        res = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
        asm_text = res.stdout
        lines = []
        # Remove addresses, e.g.  ,     1a6:  callq  <L9> → callq  <L9>
        # Reformat bb labels, e.g.,     <L9>              → .LBB0_9
        start = False
        fname = None
        for line in asm_text.splitlines():
            line = re.sub(r"^\s*[0-9a-fA-F]+:\s*", "", line)
            line = re.sub(r"<L(\d+)>", r".LBB_\1", line)
            line = line.split("#")[0]
            match = re.search(r' <([^>]+)>:', line)
            if match:
                fname = match.group(1)
                line = match.group(1) + "\n.LBB_start"
                start = True
            if ":" not in line:
                line = "\t" + line
            if not start:
                continue
            if line.strip():
                lines.append(line.rstrip())
        
        lines_nodbg = []
        # Debug info, suppose source code row number starts from 0
        # Map from line in assembly to line in source code
        self.dbg_infos = []
        for line in lines:
            if not line.startswith(";"):
                lines_nodbg.append(line)
                continue
            rowno_str = line.split(":")[-1]
            if rowno_str != "":
                self.dbg_infos.append((len(lines_nodbg), int(rowno_str) - 1))

        self.asm = "\n".join(lines_nodbg)
        self.asm_path = fpath.replace(".o", ".s")

        # Add data info
        if self.data_info:
            self.asm += "\nDATA SECTION:\n"
            info = self.gen_data_info(fpath)
            for key, val in info.items():
                if val == "":
                    continue
                self.asm += key + ":\n" + val
        with open(self.asm_path, "w") as f:
            f.write(self.asm)
        return self.asm

import argparse
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--path", type=str, required=True, help=".o file to disassemble")
    args = parser.parse_args()
    disasm = DisAssembler(True)
    asm = disasm.apply(args.path)
    print(simplify_asm(asm))
