import os
import json
import subprocess
from multiprocessing import Pool, cpu_count

from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import Config
from deps import *

config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
gcc = "../../scripts/cc/gcc/12/bin/gcc"


def worker(row):
    cc = Compiler()
    task_name = row["task_name"]

    try:
        c_path = f".decompile/{task_name}.c"
        bin_path = f".binary/{task_name}.o"

        if not os.path.exists(c_path):
            return None

        gt_asm = cc.disassembler.apply(bin_path)


        with open(c_path, "r") as f:
            pred = f.read()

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
        except Exception:
            valid = False

        res  = (task_name, dist, valid, match)
        print(res)
        return res

    except Exception as e:
        print("ERR", task_name, e)
        return None


if __name__ == "__main__":
    with open("data.json") as f:
        data = json.load(f)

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

    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists)))