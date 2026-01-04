from pdec.compiler import Compiler
from pdec.metric import edit_dist
from tqdm import tqdm
import argparse
import math
import json
import multiprocessing as mp
import os


def process_one(tup):
    """
    单条 workload 的处理逻辑（必须是 top-level function）
    """
    try:
        gt_asm, code, compiler, flags, pred = tup

        if gt_asm is None:
            return None, "skip"

        cc = Compiler(compiler, flags)
        pred_asm, error = cc.apply(pred)

        if pred_asm is None:
            error = error[:200] if error else None
        else:
            error = None

        dist = edit_dist(gt_asm, pred_asm)
        if dist == 0:
            return None, "skip"

        new_tup = (code, compiler, flags, pred, gt_asm, pred_asm, error)
        return new_tup, "ok"

    except Exception as ex:
        return None, "error"


def compile_code(fpath: str, args):
    with open(fpath, "r") as f:
        code_tups = json.load(f)

    total = len(code_tups)
    workloads_per_node = math.ceil(total / args.nodes)
    start = args.node_id * workloads_per_node
    end = min(start + workloads_per_node, total)
    local_workloads = code_tups[start:end]

    print(
        f"[Node {args.node_id}] "
        f"Processing {len(local_workloads)} samples "
        f"with {args.cpus} processes"
    )

    res = []
    n_skipped = 0
    n_error = 0

    with mp.Pool(processes=args.cpus) as pool:
        for out, status in tqdm(
            pool.imap_unordered(process_one, local_workloads),
            total=len(local_workloads)
        ):
            if status == "ok":
                res.append(out)
            elif status == "skip":
                n_skipped += 1
            else:
                n_error += 1

    print(
        f"[Node {args.node_id}] "
        f"skipped {n_skipped}, errors {n_error}, kept {len(res)}"
    )

    os.makedirs("../compiled_datas", exist_ok=True)
    out_path = f"../compiled_datas/data_{args.node_id}.json"
    with open(out_path, "w") as f:
        json.dump(res, f)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Parallel workload executor per node.")
    parser.add_argument("-n", "--nodes", type=int, required=True, help="Total number of nodes")
    parser.add_argument("-c", "--cpus", type=int, required=True, help="Number of CPUs per node")
    parser.add_argument("-id", "--node_id", type=int, required=True, help="This node's ID (0-based)")
    args = parser.parse_args()

    mp.set_start_method("spawn", force=True)  # 安全起见（尤其在集群/SLURM）
    compile_code("../datas/merged.json", args)