import os
import argparse
import tempfile
import subprocess
from pdec.utils import *
from pdec.disassembler import DisAssembler
import shutil

class Compiler:
    def __init__(self, folder:str = None,
                       compiler: str = "gcc",
                       flags: list = ["-O3", "-lm"],
                       data_info: bool = True):
        self.flags = flags
        self.remove_folder = False
        if folder == None:
            self._tempdir = tempfile.TemporaryDirectory()
            self.folder = self._tempdir.name
            self.remove_folder = True
        else:
            self.folder = folder
        self.compiler = compiler
        self.disassembler = DisAssembler(data_info)

        self.code_info = {}
        self.idx2code = []
        self.gt_asm = None
    
    def __del__(self):
        if self.remove_folder:
            self._tempdir.cleanup()

    
    def show_flag(self):
        return self.compiler + " " + " ".join(self.flags)
    
    # C -> binary -> assembly
    def apply(self, code: str):
        # No repeat
        if code not in self.code_info:
            idx = len(self.idx2code)
            self.idx2code.append(code)
            self.code_info[code] = {}
            # Compile to binary with dbg info
            path = os.path.join(self.folder, "kernel_%d.c"%idx)
            with open(path, "w") as f:
                f.write(code)
            bin_path = path.replace(".c", ".o")
            asm_cmd = [self.compiler, "-g", ] + self.flags + [ "-c", path, "-o", bin_path]
            res = subprocess.run(asm_cmd, capture_output=True, text=True)
            # Then disassemble
            asm, error = None, None
            if os.path.exists(bin_path) != False:
                self.disassembler.apply(bin_path)
                asm = self.disassembler.asm
                self.code_info[code]["dbg"] = list(self.disassembler.dbg_infos)
            self.code_info[code]["asm"] = asm
            self.code_info[code]["error"] = res.stderr
            self.code_info[code]["idx"] = idx
            # Generate rowno info when valid
            if not res.stderr and os.path.exists(bin_path) != False:
                self.gen_cfg_info(code)
        return self.code_info[code]["asm"], self.code_info[code]["error"]
    
    def gen_cfg_info(self, code: str):
        # Call apply first if it is a new piece of code
        assert code in self.code_info
        asm = self.code_info[code]["asm"]
        dbg_info = self.code_info[code]["dbg"]
        lines = asm.split("\n")
        # collect lines of branch insts and bb labels
        cfg_lines = []
        cfg_linenos = []
        for idx, line in enumerate(lines):
            if line_is_bblabel(line) or line_is_br(line):
                cfg_lines.append(line)
                cfg_linenos.append(idx)

        # Infer the rowno in the source code
        # Only attach to bb labels
        cfg_rownos = []
        for lineno, rowno in dbg_info:
            for idx, cfg_lineno in enumerate(cfg_linenos):
                if idx == len(cfg_linenos) - 1:
                    continue
                if not line_is_bblabel(lines[cfg_lineno]):
                    continue
                # This can be label or a jump inst
                nxt_cfg_lineno = cfg_linenos[idx + 1] 
                # Record rowno if the line with dbg is in current bb
                if cfg_lineno <= lineno and lineno < nxt_cfg_lineno:
                    cfg_rownos.append((idx, rowno))
        self.code_info[code]["asm_cfg"] = (cfg_lines, cfg_rownos)
    
    def dump_cfg_info(self, code: str):
        assert code in self.code_info
        asm = self.code_info[code]["asm"]
        lines = asm.split("\n") 
        cfg_lines, cfg_rownos = self.code_info[code]["asm_cfg"]
        line_wth_tag = list(cfg_lines)
        visited = set()
        for line_no, row_no in cfg_rownos:
            if line_no in visited:
                continue
            line_wth_tag[line_no] += "\t\t[C Source Line: %3d] "%row_no 
            visited.add(line_no)
        return "\n".join(line_wth_tag)
    
    def dump_code(self, code: str):
        lines = code.split("\n")
        line_wth_tag = []
        for idx, line in enumerate(lines):
            line_wth_tag.append("[Line: %3d]    "%idx + line) 
        return "\n".join(line_wth_tag)
    
    # Compare generated asm and ground truth asm to find the first non-matching point in C
    def get_first_non_match_line(self, code: str):
        cfg_lines, cfg_rownos = self.code_info[code]["asm_cfg"]

        gt_lines = self.gt_asm.split("\n") 
        gt_cfg_lines = []
        for idx, line in enumerate(gt_lines):
            if line_is_bblabel(line) or line_is_br(line):
                gt_cfg_lines.append(line)
        
        error_pos = self.first_diff_index(cfg_lines, gt_cfg_lines)
        if error_pos == None:
            return None
        if error_pos == len(cfg_lines):
            error_pos -= 1
        error_row = len(code.split("\n")) - 1
        for line_no, row_no in cfg_rownos:
            if line_no <= error_pos:
                error_row = row_no
        return error_row

    def first_diff_index(self, cfg_lines, gt_cfg_lines):
        min_len = min(len(cfg_lines), len(gt_cfg_lines))
        for i in range(min_len):
            if cfg_lines[i] != gt_cfg_lines[i]:
                return i 
        if len(cfg_lines) != len(gt_cfg_lines):
            return min_len
        return None

if __name__ == "__main__":
    argparser = argparse.ArgumentParser()
    argparser.add_argument("-i", type=str)
    argparser.add_argument("-c", type=str, default="gcc")
    argparser.add_argument("-f", nargs="+", type=str, default=["-O3"])
    argparser.add_argument("-p", type=str, default=None)
    args = argparser.parse_args()

    compiler = Compiler(args.p, compiler=args.c, flags=args.f)
    with open(args.i, "r") as f:
        code = f.read()
    asm, error = compiler.apply(code)
    print(asm)


        


