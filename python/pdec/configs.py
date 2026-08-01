import os
import random
from itertools import product
from tqdm import tqdm
import subprocess
import tempfile
import sys

config_end_token = "\n// <|end_of_config|>\n"

# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------
cc_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../scripts/cc")

# ------------------------------------------------------------
# Compilers
# ------------------------------------------------------------

# GCC
gcc_compilers = {
    "gcc-9" : os.path.join(cc_path, "gcc/9/bin/gcc"),
    "gcc-10": os.path.join(cc_path, "gcc/10/bin/gcc"),
    "gcc-11": os.path.join(cc_path, "gcc/11/bin/gcc"),
   #"gcc-12": os.path.join(cc_path, "gcc/12/bin/gcc"),
    "gcc-12": "/usr/bin/gcc",
    "gcc-13": os.path.join(cc_path, "gcc/13/bin/gcc"),
}
gcc_flags = ["-O1", "-O2", "-O3", "-Os"]

# Clang
clang_compilers = {
    "clang-10": os.path.join(cc_path, "clang/10/bin/clang"),
    "clang-11": os.path.join(cc_path, "clang/11/bin/clang"),
    "clang-12": os.path.join(cc_path, "clang/12/bin/clang"),
    "clang-13": os.path.join(cc_path, "clang/13/bin/clang"),
    "clang-14": os.path.join(cc_path, "clang/14/bin/clang"),
    "clang-15": os.path.join(cc_path, "clang/15/bin/clang"),
    "clang-16": os.path.join(cc_path, "clang/16/bin/clang"),
}
clang_flags = ["-O1", "-O2", "-O3", "-Os", "-Oz"]


name2compiler = gcc_compilers | clang_compilers

cc_info = {
           "clang": (list(clang_compilers), clang_flags),
           "gcc"  : (list(gcc_compilers), gcc_flags), 
        }

def get_cc_type(compiler: str):
    cc_type = compiler.split("-")[0]
    assert cc_type in cc_info
    return cc_type

def rm_config(code: str):
    lines = code.split("\n")
    lines = [x for x in lines if not x.startswith("//")]
    return "\n".join(lines)


class Config:
    def __init__(self, compiler = None, flags = None):
        self.compiler = compiler
        self.flags = flags
        self.sep = " || "
        self.tag = "// Config: "
    
    def to_str(self):
        return self.tag + self.compiler + self.sep + " ".join(self.flags)
    
    def __str__(self):
        return self.to_str()

    def __repr__(self):
        return self.__str__()

    def from_str(self, ss: str):
        assert self.tag in ss
        ss = ss.replace(self.tag, "")
        self.compiler, flags = ss.split(self.sep)
        self.flags = flags.split(" ")
    
    def get_compiler_bin(self):
        assert self.compiler != None
        return name2compiler[self.compiler]
    
    def get_flags(self):
        assert self.flags != None
        return self.flags

    def from_code(self, code: str):
        lines = code.split("\n")
        compiler, flags = None, None
        for line in lines:
            if self.tag in line:
                self.from_str(line)
                break
    
    def change_code(self, code: str):
        lines = code.split("\n")
        ss = self.to_str()
        all_lines = []
        for line in lines:
            if self.tag in line:
                line = ss
            all_lines.append(line)
        return "\n".join(all_lines)

    def sample(self):
        cc_type = random.choice(list(cc_info.keys()))
        cc_names, flags = cc_info[cc_type]
        cc_name = random.choice(cc_names)
        flag = random.choice(flags)
        self.compiler = cc_name
        self.flags = [flag]

def make_config_from_code(code: str):
    config = Config()
    config.from_code(code)
    return config
