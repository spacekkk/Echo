import os
import json
import subprocess

gcc = "../../scripts/cc/gcc/12/bin/gcc"
strip_tool = "strip"

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    for fname in data.keys():
        c = data[fname]["ref.c"]
        c_path = f".c/{fname}.c"
        o_path = f".binary/{fname}.o"

        with open(c_path, "w") as f:
            f.write(c)

        subprocess.run([gcc, "-O3", "-c", c_path, "-o", o_path], check=True)
        subprocess.run([strip_tool, "--strip-all", "-K", "func0", o_path], check=True)