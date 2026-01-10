import os
import argparse
import tempfile
import subprocess
from pdec.utils import *
from pdec.disassembler import DisAssembler
from pdec.configs import *
import shutil

class Compiler:
    def __init__(self, compiler: str = "gcc",
                       flags: list = ["-O3"],
                       strip: bool = True,
                       data_info: bool = True):
        self.flags = flags
        self.compiler = compiler
        self.disassembler = DisAssembler(data_info)
        self.strip = strip
        self.gt_asm = None
    
    def show_flag(self):
        return self.compiler + " " + " ".join(self.flags)
    
    
    # C -> binary -> assembly
    def apply(self, code: str, infer_cfgs: bool = False):
        infer_cfgs = False
        if infer_cfgs:
            compiler, flags, strip = self.infer_cfg(code)
        else:
            compiler, flags, strip = self.compiler, self.flags, self.strip

        if compiler not in name2compiler:
            compiler, flags = self.compiler, self.flags
        
        asm, error = None, None
        with tempfile.NamedTemporaryFile(suffix=".c", mode="w", delete=False) as f:
            path = f.name
            f.write(code)
        bin_path = path.replace(".c", ".o")
        cmd = [compiler, "-g"] + flags + ["-c", path, "-o", bin_path]
        res = subprocess.run(cmd, capture_output=True, text=True)
        if res.returncode != 0:
            error = res.stderr
        if os.path.exists(bin_path):
            if strip:
                subprocess.run(
                    ["strip", bin_path],
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    check=True,
                )
            self.disassembler.apply(bin_path)
            asm = self.disassembler.asm
        if os.path.exists(path): os.remove(path)
        if os.path.exists(bin_path): os.remove(bin_path)
        return asm, error
    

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


        


