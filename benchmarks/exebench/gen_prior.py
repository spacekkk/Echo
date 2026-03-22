import os
import json
import subprocess
import tempfile
from pathlib import Path
from tqdm import tqdm

from pdec.prior.ghidra_prior import gen_ghidra_priors

gcc = "../../scripts/cc/gcc/12/bin/gcc"
strip_bin = "strip"


def build_temp_stripped_binary(code: str, gcc_path: str, strip_path: str, workdir: str, name: str, fname: str) -> str:
    src_path = os.path.join(workdir, f"{name}.c")
    bin_path = os.path.join(workdir, name)

    wrapped_code = code + """

int main(void) {
    return 0;
}
"""

    with open(src_path, "w") as f:
        f.write(wrapped_code)

    subprocess.run(
        [gcc_path, "-O3", src_path, "-lm", "-fno-inline", "-o", bin_path],
        check=True,
    )

    subprocess.run(
        [strip_path, "--strip-all", "-K", fname, bin_path],
        check=True,
    )

    return bin_path


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".prior", exist_ok=True)

    task_names = []
    bin_paths = []
    fnames = []

    with tempfile.TemporaryDirectory() as tmpdir:
        for idx, row in tqdm(enumerate(data), total=len(data)):
            fname = row["task_name"]
            func_dep = row["synth_deps"]
            func_body = row["func_def"]
            code = func_dep + "\n" + func_body + "\n" + row['synth_io_pairs']['dummy_funcs'][0]
            safe_name = f"tmp_{idx}_{fname}"

            bin_path = build_temp_stripped_binary(
                code=code,
                gcc_path=gcc,
                strip_path=strip_bin,
                workdir=tmpdir,
                name=safe_name,
                fname = row["fname"]
            )

            task_names.append(fname)
            bin_paths.append(bin_path)
            fnames.append(row["fname"])

        priors = gen_ghidra_priors(
            bins=bin_paths,
            fnames=fnames,
            n_proc=32,
            timeout=120,
        )

        for task_name, prior in zip(task_names, priors):
            out_path = Path(".prior") / f"{task_name}.c"
            with open(out_path, "w") as f:
                f.write("" if prior is None else prior)