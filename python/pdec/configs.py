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
    "gcc-12": os.path.join(cc_path, "gcc/12/bin/gcc"),
    "gcc-13": os.path.join(cc_path, "gcc/13/bin/gcc"),
}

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

name2compiler = gcc_compilers | clang_compilers

compiler_types = {"clang", "gcc"}

basic_flags = {
    "gcc": ["-O1", "-O2", "-O3", "-Os"],
    "clang": ["-O1", "-O2", "-O3", "-Os", "-Oz"],
}

binary_flags = {
    "gcc": [
        "-fno-omit-frame-pointer",
        "-fstack-protector-strong",
        "-fPIC",
        "-fno-tree-vectorize",
        "-fno-unroll-loops",
    ],
    "clang": [
        "-fno-omit-frame-pointer",
        "-fstack-protector-strong",
        "-fPIC",
        "-fno-tree-vectorize",
        "-fno-unroll-loops",
    ]
}

class Config:
    def __init__(self):
        self.compiler :str = None
        self.flags    :list= None
        self.strip    :str = None

        self.sep = " || "
        self.tag = "// Config: "
    
    def to_str(self):
        return self.tag + self.compiler + self.sep + " ".join(self.flags) + self.sep + self.strip

    def from_str(self, ss: str):
        assert self.tag in ss
        ss = ss.replace(self.tag, "")
        self.compiler, flags, self.strip = ss.split(self.sep)
        self.flags = flags.split(" ")
    
    def get_compiler_bin(self):
        return name2compiler[self.compiler]
    
    def get_flags(self):
        return self.flags

    def is_stripped(self):
        assert self.strip in ["True", "False"]
        return self.strip == "True"
    
    def from_code(self, code: str):
        lines = code.split("\n")
        compiler, flags, strip = None, None, None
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
        use_gcc = random.choice([True, False])
        if use_gcc:
            compiler_name, compiler_bin = random.choice(list(gcc_compilers.items()))
            flags = random.choice(gen_gcc_flags())
        else:
            compiler_name, compiler_bin = random.choice(list(clang_compilers.items()))
            flags = random.choice(gen_clang_flags())
        do_strip = random.choice([False, True])
        if do_strip:
            self.strip = "True"
        else:
            self.strip = "False"
        self.compiler = compiler_name
        self.flags = flags

def get_cc_type(compiler: str):
    for cc_type in compiler_types:
        if cc_type in compiler:
            return cc_type
    assert 0
    return None


def strip_binary(bin_path):
    subprocess.run(["strip", "--all-strip", bin_path], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True,)

def gen_gcc_flags():
    results = []
    for opt, mask in product(basic_flags["gcc"], product([0, 1], repeat=len(binary_flags["gcc"]))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags["gcc"]):
            if enabled:
                flags.append(flag)
        results.append(flags)
    return results

def gen_clang_flags():
    results = []
    for opt, mask in product(basic_flags["clang"], product([0, 1], repeat=len(binary_flags["clang"]))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags["clang"]):
            if enabled:
                flags.append(flag)
        results.append(flags)
    return results