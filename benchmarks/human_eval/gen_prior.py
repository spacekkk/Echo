import os
import json
import subprocess
import tempfile
from pathlib import Path
from tqdm import tqdm

from pdec.prior.ghidra_prior import gen_ghidra_priors

gcc = "../../scripts/cc/gcc/12/bin/gcc"
strip_bin = "strip"


def build_temp_stripped_binary(code: str, gcc_path: str, strip_path: str, workdir: str, name: str) -> str:
    src_path = os.path.join(workdir, f"{name}.c")
    bin_path = os.path.join(workdir, name)

    wrapped_code = code + r"""

int main(void) {
    return 0;
}
"""

    with open(src_path, "w") as f:
        f.write(wrapped_code)

    subprocess.run(
        [gcc_path, "-O3", src_path, "-lm","-o", bin_path],
        check=True,
    )

    subprocess.run(
        [strip_path, "--strip-all", "-K", "func0", bin_path],
        check=True,
    )

    return bin_path


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".prior", exist_ok=True)

    task_names = []
    bin_paths = []

    with tempfile.TemporaryDirectory() as tmpdir:
        for idx, item in enumerate(tqdm(data, desc="Building temp stripped binaries")):
            task_name = item["task_name"]
            func_dep = item.get("func_dep", "")
            func = item.get("func", "")
            code = func_dep + "\n" + func
            safe_name = f"tmp_{idx}_{task_name}"

            bin_path = build_temp_stripped_binary(
                code=code,
                gcc_path=gcc,
                strip_path=strip_bin,
                workdir=tmpdir,
                name=safe_name,
            )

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
