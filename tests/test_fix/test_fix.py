import os
import csv
from tqdm import tqdm
from trusted_lift.decompile import Decompiler

info = {
    "bruce": {
        "root"      : "../../benchmarks/bruce/examples",
        "dirname"   : "bruce_res",
    },
    "dbench": {
        "root"      : "../../benchmarks/decompile_bench_human_eval/examples",
        "dirname"   : "dbench_res",
    }
}

def lift(name, bin_path):
    decompiler = Decompiler()
    decompiler.set_task(name, bin_path)
    return decompiler.apply()[1]

def fix(name, bin_path, log_path):
    decompiler = Decompiler()
    decompiler.set_task(name, bin_path)
    return decompiler.fix(os.path.join(log_path, name))

def gen_pseudo(dset_name: str):
    root = os.path.realpath(info[dset_name]["root"])
    tasks = [d for d in os.listdir(root)
             if os.path.isdir(os.path.join(root, d))]
    for name in tqdm(tasks):
        if dset_name == "dbench" and int(name.split("_")[-1]) < 163:
            continue

        task_dir = os.path.join(root, name)
        bin_path = os.path.join(task_dir, "ref.o")
        print("Running ghidra for ", bin_path)
        os.system("python3 ../../scripts/run_ghidra.py --bin " + bin_path)


def test(dset_name:str, dofix: bool):
    # Should execute ./make_asm.sh first
    dset_info = info[dset_name]
    root = os.path.realpath(dset_info["root"])
    tasks = [d for d in os.listdir(root) if os.path.isdir(os.path.join(root, d))]
    
    dirname = dset_info["dirname"]
    if not os.path.exists(dirname):
        os.system("tar -xzvf prev_logs/%s.tar.gz"%dirname)

    dists = {}
    for name in tasks:
        if dset_name == "dbench" and int(name.split("_")[-1]) < 163:
            continue

        task_dir = os.path.join(root, name)
        bin_path = os.path.join(task_dir, "ref.o")
        print(f"\nRunning task: {name}")
        if dofix:
            result = fix(name, bin_path, dirname)
        else:
            result = lift(name, bin_path)
        dists[name] = result
        ## Debug
        break

    print("=== Summary ===")
    all_dists = [dists[x] for x in dists]
    zeros = [x for x in all_dists if x == 0]
    avg = sum(all_dists) / len(all_dists)
    print("Number of zero dists     : %d / %d"%(len(zeros), len(all_dists)))
    print("Average                  : ", avg)




if __name__ == "__main__":
  # gen_pseudo("bruce")
    test("bruce", True)
    test("dbench", True)
