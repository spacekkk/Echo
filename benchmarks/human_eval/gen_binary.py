import os
import json
import subprocess
from tqdm import tqdm
import tempfile

gcc = "../../scripts/cc/gcc/12/bin/gcc"
if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)
    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".pseudo", exist_ok=True)
    os.makedirs(".c", exist_ok=True)
    for item in tqdm(data):
        fname = item["task_name"]
        c_path = f".c/{fname}.c"
        func_dep = item.get("func_dep", "")
        func = item.get("func", "")
        with open(c_path, "w") as f:
            f.write(func_dep + "\n" + func)
        subprocess.run([gcc, "-O3", "-c", c_path, "-o", f".binary/{fname}.o"], check=True)
        pseudo = item.get("ghidra_pseudo", "")
        p_path = f".pseudo/{fname}.c"
        with open(p_path, "w") as f:
            f.write(pseudo)
    

