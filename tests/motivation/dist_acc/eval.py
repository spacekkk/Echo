import os
import json
import subprocess
from multiprocessing import Pool, cpu_count
from pdec.disassembler import DisAssembler
from pdec.compiler import Compiler
from pdec.metric import edit_dist

GCC = "../../../scripts/cc/gcc/12/bin/gcc"

BIN_DIR = ".binary"
EVAL_DIR = ".eval_mp"
os.makedirs(EVAL_DIR, exist_ok=True)

mode = "e2e_200"

def eval_one(args):
    task_name, dep, record_id, gt_asm, pred, test = args
    disasm = DisAssembler()
    cc = Compiler(compiler=GCC, flags=["-O3"], strip=False)

    # pred asm
    try:
        asm, _ = cc.apply(pred)
        dist = edit_dist(gt_asm, asm)
    except Exception as ex:
    #   print(ex)
        return task_name, record_id, None, False

    # exact match => valid
    if dist == 0:
        return task_name, record_id, dist, True

    # wrapper test
    test_c = os.path.join(EVAL_DIR, f"{task_name}_{record_id}.c")
    exe_path = os.path.join(EVAL_DIR, f"{task_name}_{record_id}")

    with open(test_c, "w") as f:
        f.write(dep + pred + "\n" + test)

    # compile
    try:
        subprocess.run(
            [GCC, "-O3", test_c, "-o", exe_path],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
    except Exception as ex:
     #  print(ex)
        return task_name, record_id, dist, False

    # run
    try:
        subprocess.run(
            [exe_path],
            check=True,
            timeout=10,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        valid = True
    except Exception as ex:
     #  print(ex)
        valid = False
    print([task_name, record_id, dist, valid])

    return task_name, record_id, dist, valid


def main():
    # ---------- load data.json (task-level info) ----------
    with open("../../../benchmarks/human_eval/data.json", "r") as f:
        data = json.load(f)

    task2test = {
        item["task_name"]: item["test"]
        for item in data
        if "test" in item
    }
    task2dep = {
        item["task_name"]: item["func_dep"]
        for item in data
        if "func_dep" in item
    }

    # ---------- load e2e.json (preds only) ----------
    with open("%s.json"%mode, "r") as f:
        e2e = json.load(f)

    tasks = []
    for task_name, task_info in e2e.items():
        if task_name not in task2test:
            continue
        test = task2test[task_name]
        dep = task2dep[task_name]
        asm = task_info["asm"]
        for i, pred in enumerate(task_info["records"]):
            tasks.append((task_name, dep, i, asm, pred, test))

    print(f"Total records to eval: {len(tasks)}")

    # ---------- prepare output ----------
    results = {}
    for task_name, task_info in e2e.items():
        task_info["dists"] = [None] * len(task_info["records"])
        task_info["valids"] = [None] * len(task_info["records"])
        results[task_name] = task_info
    

    # ---------- multiprocessing ----------
    with Pool(processes=cpu_count()) as pool:
        for task_name, rid, dist, valid in pool.imap_unordered(eval_one, tasks):
            results[task_name]["dists"][rid] = dist
            results[task_name]["valids"][rid] = valid

    # ---------- save ----------
    with open("%s_eval.json"%mode, "w") as f:
        json.dump(results, f, indent=2)

    print("Evaluation finished.")


if __name__ == "__main__":
    main()