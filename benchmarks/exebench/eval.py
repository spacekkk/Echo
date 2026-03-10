import os
import json
import subprocess
from pathlib import Path
from multiprocessing import Pool, cpu_count

from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import Config
from deps import *

config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
gcc = "../../scripts/cc/gcc/12/bin/gcc"


psychec_gen_path = "../../../psychec/psychecgen"
psychec_solver_path = "../../../psychec/psychecsolver-exe"
def infer_header(c_path: str) -> str:
    c_file = Path(c_path)
    if c_file.suffix != ".c":
        raise ValueError(f"Expected a .c file, got: {c_path}")
    header_path = c_file.with_suffix(".h")
    cstr_path = c_file.with_suffix(".cstr")
    subprocess.run(
        [psychec_gen_path, str(c_file), "-o", str(cstr_path)],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    subprocess.run(
        [psychec_solver_path, "-i", str(cstr_path), "-o", str(header_path)],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    return header_path.read_text(encoding="utf-8")



need_header = True

def worker(row):
    cc = Compiler()
    task_name = row["task_name"]

    decompile_dir = row.get("_decompile_dir", ".decompile")

    try:
        c_path = f"{decompile_dir}/{task_name}.c"
        bin_path = f".binary/{task_name}.o"

        if not os.path.exists(c_path):
            return None

        gt_asm = cc.disassembler.apply(bin_path)


        with open(c_path, "r") as f:
            pred = f.read()

        if need_header:
            header = infer_header(c_path)
            pred = header + "\n" + pred

        asm = cc.apply(pred, config)
        dist = edit_dist(gt_asm, asm)

        match = False
        valid = False

        if dist == 0:
            match = True
            valid = True
            return (task_name, dist, valid, match)

        synth_wrapper = Wrapper(
            c_deps=pred + "\n" + row['synth_io_pairs']['dummy_funcs'][0],
            func_c_signature=row['func_head_types'].replace('extern', ''),
            func_assembly=None,
            cpp_wrapper=row['synth_exe_wrapper']
        )

        try:
            observed_output = synth_wrapper(
                exebench_dict_to_dict(row['synth_io_pairs']['input'][0])
            )

            valid = diff_io(
                observed_output=observed_output,
                expected_output=exebench_dict_to_dict(
                    row['synth_io_pairs']['output'][0]
                )
            )
        except Exception as ex:
            print(ex)
            valid = False

        res  = (task_name, dist, valid, match)
        print(res)
        return res

    except Exception as e:
        print("ERR", task_name, e)
        return None


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("-m", "--model", default="pdec",
                        help="Model name: 'pdec' → .decompile/, 'slade' → .decompile_slade/, etc.")
    args = parser.parse_args()
    decompile_dir = ".decompile" if args.model == "pdec" else f".decompile_{args.model}"

    with open("data.json") as f:
        data = json.load(f)
        data = data

    for row in data:
        row["_decompile_dir"] = decompile_dir

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

    valid_tasks = []
    matches = []
    dists = []

    for r in results:
        if r is None:
            continue
        task_name, dist, valid, match = r

        dists.append(dist)
        if valid:
            valid_tasks.append(task_name)
        if match:
            matches.append(task_name)

        print([task_name, dist, valid])

    print(f"\n[exebench/{args.model}] Evaluated {len(dists)}/{len(data)} tasks "
          f"({len(data) - len(dists)} missing from {decompile_dir}/)")
    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))