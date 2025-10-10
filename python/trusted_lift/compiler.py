import os
import time
import subprocess
from trusted_lift.utils import *

class Compiler:
    def __init__(self, compiler: str = "clang", flags: list = ["-O3"]):
        self.compiler = compiler
        self.flags = flags
    
    def apply(self, fpath: str):
        if not fpath.endswith(".c"):
            raise ValueError(f"{fpath} should end with .c")
        if not os.path.exists(fpath):
            raise FileNotFoundError(fpath)
        self.perfect_asm_path = fpath.replace(".c", ".s")
        self.bin_path = fpath.replace(".c", ".o")
        asm_cmd = [self.compiler, "-g", "-S", "-fno-verbose-asm"] + self.flags\
                 + [fpath, "-o", self.perfect_asm_path]
        res = subprocess.run(asm_cmd, capture_output=True, text=True)
        if res.stderr:
            return res.stderr
        asm_cmd = [self.compiler, "-c", self.perfect_asm_path, "-o", self.bin_path]
        res = subprocess.run(asm_cmd, capture_output=True, text=True)
        assert not res.stderr
        return None
