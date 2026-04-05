import os
import json
import subprocess
from tqdm import tqdm

gcc = "../../scripts/cc/gcc/12/bin/gcc"
strip_tool = "strip"


def pick_deps(row):
    real_deps = row.get("real_deps")
    synth_deps = row.get("synth_deps")

    if real_deps is not None and str(real_deps).strip():
        return real_deps
    if synth_deps is not None:
        return synth_deps
    return ""


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    for idx, row in tqdm(enumerate(data), total=len(data)):
        fname = row["task_name"]
        c_path = f".c/{fname}.c"
        o_path = f".binary/{fname}.o"

        func_dep = pick_deps(row)
        func_body = row["func_def"]

        with open(c_path, "w") as f:
            if func_dep:
                f.write(func_dep + "\n" + func_body)
            else:
                f.write(func_body)

        subprocess.run([gcc, "-O3", "-c", c_path, "-o", o_path], check=True)
        subprocess.run([strip_tool, "--strip-all", "-K", "func0", o_path], check=True)