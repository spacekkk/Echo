import os
import json
import subprocess
from multiprocessing import Pool, cpu_count

from pdec.disassembler import DisAssembler
from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import edit_dist

config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
gcc = "../../scripts/cc/gcc/12/bin/gcc"

# Turn this on for llm4dec
need_header = True

def worker(item):
    cc = Compiler()

    task_name = item["task_name"]
    test = item["test"]

    c_path = f".decompile/{task_name}.c"
    bin_path = f".binary/{task_name}.o"
    

    if not os.path.exists(c_path):
        return None

    gt_asm = cc.disassembler.apply(bin_path)

    with open(c_path, "r") as f:
        pred = f.read()

    if need_header:
        header = item["func_dep"]
        pred = header + "\n" + pred

    asm = cc.apply(pred, config)
    dist = edit_dist(gt_asm, asm)
    match = (dist == 0)
    if match:
        return (task_name, 0, True, True)

    valid = False
    exe_path = f".eval/{task_name}"
    test_c_path = f".eval/{task_name}.c"

    with open(test_c_path, "w") as f:
        f.write(pred + "\n" + test)

   #print(" ".join([gcc, "-O3", test_c_path, "-o", exe_path]))
    try:
        subprocess.run(
            [gcc, "-O0", test_c_path, "-o", exe_path, "-lm"],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        subprocess.run([exe_path], check=True,
                       stdout=subprocess.DEVNULL, stderr = subprocess.DEVNULL, timeout=5)
        valid = True
    except Exception as ex:
      # print(ex)
        valid = False

    res = (task_name, dist, match, valid)
   #print(res)
    return res


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("-m", "--model", default="pdec",
                        help="Model name: 'pdec' → .decompile/, 'slade' → .decompile_slade/, etc.")
    args = parser.parse_args()
    decompile_dir = ".decompile" if args.model == "pdec" else f".decompile_{args.model}"

    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".eval", exist_ok=True)

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

    results = [r for r in results if r is not None]

    dists = [r[1] for r in results]
    matches = [r for r in results if r[2]]
    valids = [r for r in results if r[3]]

    print("exe ratio    : %.4f" % (len(valids) / len(results)))
    print("match ratio  : %.4f" % (len(matches) / len(results)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists)))
