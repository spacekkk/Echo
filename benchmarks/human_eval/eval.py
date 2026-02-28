import os
import json
import subprocess
from pdec.disassembler import DisAssembler 
from pdec.compiler import Compiler 
from pdec.configs import Config
from pdec.utils import edit_dist
from tqdm import tqdm

config = Config(compiler = "gcc-12", flags = ["-O3"], strip = False)
cc = Compiler() 
gcc = "../../scripts/cc/gcc/12/bin/gcc"

if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("-m", "--model", default="pdec",
                        help="Model name: 'pdec' → .decompile/, 'slade' → .decompile_slade/, etc.")
    args = parser.parse_args()
    decompile_dir = ".decompile" if args.model == "pdec" else f".decompile_{args.model}"

    with open("data.json", "r") as f:
        data = json.load(f)
    valid_tasks = []
    dists = []
    matches = []
    os.makedirs(".eval", exist_ok=True)
    for item in data:
        task_name = item["task_name"]
        test = item["test"]
        func_dep = item.get("func_dep", "")
        c_path = f"{decompile_dir}/{task_name}.c"
        bin_path = f".binary/{task_name}.o"
        if not os.path.exists(c_path):
            continue
        gt_asm = cc.disassembler.apply(bin_path)
        with open(c_path, "r") as f:
            pred = f.read()
        asm = cc.apply(pred, config) 
        dist = edit_dist(gt_asm, asm)
        dists.append(dist)
        if dist == 0:
            valid_tasks.append(task_name)
            continue

        valid = True
        exe_path = f".eval/{task_name}"
        test_c_path = f".eval/{task_name}.c"
        with open(test_c_path, "w") as f:
            f.write(pred + "\n" + test)
        try:
            subprocess.run(
                [gcc, "-O3", test_c_path, "-o", exe_path],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL
            )
        except Exception as ex:
            print(ex)
            valid = False

        if valid:
            try:
                subprocess.run([exe_path], check=True, timeout=10)
            except Exception as ex:
                print(f"[Runtime Error] {task_name}: {ex}")
                valid = False

        if valid:
            valid_tasks.append(task_name)

        print([task_name, dist, valid])

    print(f"\n[human_eval/{args.model}] Evaluated {len(dists)}/{len(data)} tasks "
          f"({len(data) - len(dists)} missing from {decompile_dir}/)")
    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))