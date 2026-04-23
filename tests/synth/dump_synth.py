import os
import json
import difflib
import shutil
import argparse
from multiprocessing import Pool, cpu_count

from tqdm import tqdm

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.synth.analyze import *


def gen_diff(truth: str, wrong: str):
    res = "".join(
        difflib.unified_diff(
            wrong.splitlines(keepends=True),
            truth.splitlines(keepends=True),
            fromfile="pred.asm",
            tofile="truth.asm",
        )
    )
    return res


def _worker(args):
    bench_name, name, item = args
    if not item:
        return None

    preds = item.get("preds", [])
    dists = item.get("dists", [])

    if not preds or not dists or len(preds) != len(dists):
        return None

    pred_dist_pairs = list(zip(preds, dists))
    pred_dist_pairs.sort(key=lambda x: x[1])

    sorted_preds = [x[0] for x in pred_dist_pairs]
    sorted_dists = [x[1] for x in pred_dist_pairs]

    best_code = sorted_preds[0]

    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler="gcc-12", flags=["-O3"])

    try:
        bin_path = f"../../benchmarks/{bench_name}/.binary/{name}.o"
        gt_asm = disasm.apply(bin_path)

        best_pred_asm = compiler.apply(best_code, config)
        if best_pred_asm is None:
            return None

        if gt_asm == best_pred_asm:
            dist = 0
        else:
            dist = edit_dist(gt_asm, best_pred_asm)

        c_path = f"../../benchmarks/{bench_name}/.c/{name}.c"
        with open(c_path, "r") as f:
            gt_code = f.read()

        return [
            name,
            gt_code,
            gt_asm,
            sorted_preds,
            sorted_dists,
            best_code,
            best_pred_asm,
            dist,
        ]
    except Exception:
        return None


def preprocess(bench_name, fpath, nproc=None, chunksize=4):
    fname = os.path.basename(fpath)
    assert bench_name in fname

    with open(fpath, "r") as f:
        datas = json.load(f)

    tasks = [(bench_name, name, item) for name, item in datas.items()]

    if nproc is None:
        nproc = min(max(1, cpu_count() - 1), 8)

    results = []
    with Pool(processes=nproc) as pool:
        for r in tqdm(
            pool.imap_unordered(_worker, tasks, chunksize=chunksize),
            total=len(tasks),
        ):
            if r is not None:
                results.append(r)

    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench_name", type=str, default="human_eval")
    parser.add_argument(
        "-f",
        "--fpath",
        type=str,
        default=None,
        help="Path to repair json",
    )
    parser.add_argument("--nproc", type=int, default=None)
    parser.add_argument("--chunksize", type=int, default=4)
    parser.add_argument("--topk", type=int, default=6)
    args = parser.parse_args()

    if args.fpath is None:
        fpath = f"records/{args.bench_name}_pdec-nd_10_10_pdec-nr_2_15_repair.json"
    else:
        fpath = args.fpath

    datas = preprocess(
        args.bench_name,
        fpath,
        nproc=args.nproc,
        chunksize=args.chunksize,
    )

    out_dir = "repair"
    if os.path.exists(out_dir):
        shutil.rmtree(out_dir)
    os.makedirs(out_dir, exist_ok=True)

    cnt = 0
    for tup in datas:
        name, gt_code, gt_asm, preds, dists, best_pred, best_pred_asm, dist = tup

        if gt_asm == best_pred_asm:
            continue

        cnt += 1
        task_dir = os.path.join(out_dir, name + "_%.3f" % round(dist, 3))
        os.makedirs(task_dir, exist_ok=True)

        for idx, pred in enumerate(preds[:args.topk]):
            fname = f"version_{idx}.c"
            with open(os.path.join(task_dir, fname), "w") as f:
                f.write(pred)

        with open(os.path.join(task_dir, "truth.c"), "w") as f:
            f.write(gt_code)

        with open(os.path.join(task_dir, "gt_asm.s"), "w") as f:
            f.write(gt_asm)

        with open(os.path.join(task_dir, "asm_diff.s"), "w") as f:
            f.write(gen_diff(gt_asm, best_pred_asm))

        with open(os.path.join(task_dir, "sorted_dists.json"), "w") as f:
            json.dump(dists[:args.topk], f, indent=2)

    print("Need repair count", cnt)