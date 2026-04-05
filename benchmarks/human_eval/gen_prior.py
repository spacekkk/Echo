import os
import json
from pathlib import Path
from tqdm import tqdm

from pdec.prior.ghidra_prior import gen_ghidra_priors


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".prior", exist_ok=True)

    task_names = []
    bin_paths = []

    for item in tqdm(data, desc="Collecting binaries"):
        task_name = item["task_name"]
        bin_path = f".binary/{task_name}.o"

        if not os.path.exists(bin_path):
            print(f"missing binary: {bin_path}")
            continue

        task_names.append(task_name)
        bin_paths.append(bin_path)

    priors = gen_ghidra_priors(
        bins=bin_paths,
        fnames=["func0"] * len(bin_paths),
        n_proc=32,
        timeout=120,
    )

    for task_name, prior in zip(task_names, priors):
        out_path = Path(".prior") / f"{task_name}.c"
        with open(out_path, "w") as f:
            f.write("" if prior is None else prior)