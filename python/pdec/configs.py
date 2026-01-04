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

# ------------------------------------------------------------
# Utilities
# ------------------------------------------------------------

def _normalize(flags):
    """Deduplicate and return a stable, sorted flag string."""
    return " ".join(sorted(set(flags)))


def strip_binary(bin_path):
    subprocess.run(
        ["strip", bin_path],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=True,
    )

# ------------------------------------------------------------
# Flag generation
# ------------------------------------------------------------

def gen_gcc_flags():
    basic = ["-O1", "-O2", "-O3", "-Os"]
    binary_flags = [
        "-fomit-frame-pointer",
        "-fno-omit-frame-pointer",
        "-fstack-protector-strong",
        "-fPIC",
        "-fno-tree-vectorize",
        "-fno-unroll-loops",
    ]

    results = []

    for opt, mask in product(basic, product([0, 1], repeat=len(binary_flags))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags):
            if enabled:
                flags.append(flag)
        results.append(_normalize(flags))

    return results


def gen_clang_flags():
    basic = ["-O1", "-O2", "-O3", "-Os", "-Oz"]
    binary_flags = [
        "-fomit-frame-pointer",
        "-fno-omit-frame-pointer",
        "-fstack-protector-strong",
        "-fPIC",
        "-fno-tree-vectorize",
        "-fno-unroll-loops",
    ]

    results = []

    for opt, mask in product(basic, product([0, 1], repeat=len(binary_flags))):
        flags = [opt, "-DNDEBUG"]
        for enabled, flag in zip(mask, binary_flags):
            if enabled:
                flags.append(flag)
        results.append(_normalize(flags))

    return results

# ------------------------------------------------------------
# Sampling
# ------------------------------------------------------------

def sample_one_config():
    """
    Randomly sample:
      - one compiler (gcc or clang)
      - one flag configuration
      - strip or not
    """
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