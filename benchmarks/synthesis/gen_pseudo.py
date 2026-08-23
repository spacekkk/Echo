import os
import json
from pathlib import Path
from tqdm import tqdm

from echo.configs import config_from_environment
from echo.prior.ghidra_prior import gen_ghidra_priors
from echo.utils import sanitize_filename_component


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    _, compiler, compiler_flag, _ = config_from_environment()
    pseudo_dir = Path(
        f".{sanitize_filename_component(compiler)}_"
        f"{sanitize_filename_component(compiler_flag)}_pseudo"
    )
    pseudo_dir.mkdir(exist_ok=True)

    task_names = []
    func_names = []
    bin_paths = []

    for fname in tqdm(data.keys(), desc="Collecting binaries"):
        bin_path = f".binary/{fname}.o"
        if not os.path.exists(bin_path):
            print(f"missing binary: {bin_path}")
            continue

        task_names.append(fname)
        func_names.append("func0")
        bin_paths.append(bin_path)

    print("Generating")
    priors = gen_ghidra_priors(
        bins=bin_paths,
        fnames=func_names,
        n_proc=16,
        timeout=240,
    )

    for task_name, prior in zip(task_names, priors):
        out_path = pseudo_dir / f"{task_name}.c"
        with open(out_path, "w") as f:
            f.write("" if prior is None else prior)
