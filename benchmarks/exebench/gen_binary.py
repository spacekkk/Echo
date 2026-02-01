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
    os.makedirs(".c", exist_ok=True)

    idx = 0
    for idx, row in tqdm(enumerate(data)):
        fname = row["task_name"]
        c_path = f".c/{fname}.c"
        func_dep = row["synth_deps"]
        func_body = row["func_def"]
        with open(c_path, "w") as f:
            f.write(func_dep + "\n" + func_body)
        subprocess.run([gcc, "-O3", "-c", c_path, "-o", f".binary/{fname}.o"], check=True)
