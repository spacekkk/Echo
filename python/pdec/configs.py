import os
import random
from itertools import product
from tqdm import tqdm
import subprocess
import tempfile
import sys

# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------
cc_path = "/nfs_global/S/bijun/cc"
N_SAMPLES = 1000   # <<< change this to control sampling budget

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

# ------------------------------------------------------------
# Utilities
# ------------------------------------------------------------
def infer_cfg(code: str, mask = True):
    lines = code.split("\n")
    compiler_tag = "// Compiler :" 
    strip_tag = "// Strip :"
    compiler, flags, strip = None, None, None
    for line in lines:
        if compiler_tag in line:
            line = line.replace(compiler_tag, "")
            compiler = line.split(" ")[0]
            flags = line.split(" ")[1:] 
        if strip_tag in line:
            line = line.replace(strip_tag, "")
            if line == "// Strip :True":
                strip = True
            else:
                strip = False
    cc_type = get_cc_type(compiler)
    if mask:
        flags = [x for x in flags if x in basic_flags[cc_type] or x in binary_flags[cc_type]]
    return compiler, flags, strip

def replace_cfg(code: str, cfg: list):
    compiler, flags, strip = cfg
    if isinstance(flags, str):
        flags = flags.split(" ")
    all_lines = []
    lines = code.split("\n")
    compiler_tag = "// Compiler :" 
    strip_tag = "// Strip :"
    for line in lines:
        if compiler_tag in line:
            all_lines.append(compiler_tag + " ".join([compiler] + flags))
        elif strip_tag in line:
            all_lines.append(strip_tag + str(strip))
        else:
            all_lines.append(line)
    return "\n".join(all_lines)


def get_cc_type(compiler: str):
    for cc_type in compiler_types:
        if cc_type in compiler:
            return cc_type
    assert 0
    return None

def encode_flags(flags: list):
    assert isinstance(flags, list)
    return " ".join(flags)

def decode_flags(flags: str):
    assert isinstance(flags, str)
    return flags.split(" ")

def _normalize(flags):
    """Deduplicate and return a stable, sorted flag string."""
    return " ".join(sorted(set(flags)))


def strip_binary(bin_path):
    subprocess.run(["strip", bin_path], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True,)

# ------------------------------------------------------------
# Flag generation
# ------------------------------------------------------------

def gen_gcc_flags():
    results = []
    for opt, mask in product(basic_flags["gcc"], product([0, 1], repeat=len(binary_flags["gcc"]))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags["gcc"]):
            if enabled:
                flags.append(flag)
        results.append(_normalize(flags))
    return results

def gen_clang_flags():
    results = []
    for opt, mask in product(basic_flags["clang"], product([0, 1], repeat=len(binary_flags["clang"]))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags["clang"]):
            if enabled:
                flags.append(flag)
        results.append(_normalize(flags))
    return results

# ------------------------------------------------------------
# Sampling
# ------------------------------------------------------------

def sample_one_config():
    use_gcc = random.choice([True, False])
    if use_gcc:
        compiler_name, compiler_bin = random.choice(list(gcc_compilers.items()))
        flags = random.choice(gen_gcc_flags())
    else:
        compiler_name, compiler_bin = random.choice(list(clang_compilers.items()))
        flags = random.choice(gen_clang_flags())
    do_strip = random.choice([False, True])
    return compiler_name, compiler_bin, flags.split(), do_strip

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------

if __name__ == "__main__":

    c_code = r"""
    #include <stdio.h>

    int foo(int x) {
        return x * 2 + 1;
    }

    int main(void) {
        printf("%d\n", foo(21));
        return 0;
    }
    """

    success = 0
    failed = 0

    print(f"[INFO] Random sampling {N_SAMPLES} configurations")

    for i in tqdm(range(N_SAMPLES)):
        compiler_name, compiler_bin, flags, do_strip = sample_one_config()

        with tempfile.TemporaryDirectory() as tmpdir:
            c_path = os.path.join(tmpdir, "test.c")
            out_bin = os.path.join(tmpdir, "a.out")

            with open(c_path, "w") as f:
                f.write(c_code)

            cmd = [compiler_bin] + flags.split() + [c_path, "-o", out_bin]

            print("\n[SAMPLE {}]".format(i))
            print("  Compiler :", compiler_name)
            print("  Flags    :", flags)
            print("  Strip    :", do_strip)
            print("  Command  :", " ".join(cmd))

            try:
                subprocess.run(
                    cmd,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    check=True,
                )

                if do_strip:
                    strip_binary(out_bin)

                success += 1

            except subprocess.CalledProcessError:
                print("  [ERROR] Compilation or strip failed")
                failed += 1

    print("\n[SUMMARY]")
    print("  Success:", success)
    print("  Failed :", failed)

    if failed > 0:
        sys.exit(1)
    else:
        sys.exit(0)