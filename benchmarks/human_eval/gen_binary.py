import os
import json
import subprocess
from tqdm import tqdm

gcc = "../../scripts/cc/gcc/12/bin/gcc"
strip_tool = "strip"

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    for item in tqdm(data):
        task_name = item["task_name"]
        c_path = f".c/{task_name}.c"
        o_path = f".binary/{task_name}.o"

        func_dep = item.get("func_dep", "")
        func = item.get("func", "")

        with open(c_path, "w") as f:
            if func_dep:
                f.write(func_dep + "\n" + func)
            else:
                f.write(func)

        subprocess.run([gcc, "-O3", "-c", c_path, "-o", o_path], check=True)
        subprocess.run([strip_tool, "--strip-all", "-K", "func0", o_path], check=True)