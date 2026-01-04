import os
import json
import subprocess
from tqdm import tqdm
import tempfile

gcc = "../../scripts/cc/gcc/12/bin/gcc"
if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs("binary", exist_ok=True)
    os.makedirs("c", exist_ok=True)
    tasks = []
    for item in data:
        opt = item.get("opt", "")
        lang = item["language"]
        assert lang in ["c", "cpp"]
        if lang != "c" or opt != "O0":
            continue
        tasks.append(item)


    idx = 0
    for idx, item in tqdm(enumerate(tasks)):
        fname = "task_%d"%idx
        c_path = f"c/{fname}.c"
        func_dep = item.get("func_dep", "")
        func = item.get("func", "")
        test = item.get("test", "")
        with open(c_path, "w") as f:
            f.write(func_dep + "\n" + func)
        subprocess.run([gcc, "-O3", "-c", c_path, "-o", f"binary/{fname}.o"], check=True)
