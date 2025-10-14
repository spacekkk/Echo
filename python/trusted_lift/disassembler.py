import os
import time
import subprocess
from trusted_lift.utils import *

class DisAssembler:
    def __init__(self):
        pass
    
    def apply(self, fpath: str):
        if not fpath.endswith(".o"):
            raise ValueError(f"{fpath} should end with .o")
        if not os.path.exists(fpath):
            raise FileNotFoundError(fpath)
        cmd = ["llvm-objdump", "-d", "-l", "--symbolize-operands", "--no-show-raw-insn", fpath]
        res = subprocess.run(cmd, capture_output=True, text=True)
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

        with open(self.asm_path, "w") as f:
            f.write(self.asm)

import argparse
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--path", type=str, required=True, help=".o file to disassemble")
    args = parser.parse_args()
    disasm = DisAssembler()
    disasm.apply(args.path)
