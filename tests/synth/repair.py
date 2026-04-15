import os
import json
import shutil
import argparse
from tqdm import tqdm
from multiprocessing import Pool, cpu_count

from pdec.repair import repair
from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *


def _worker(args):
    bench_name, name, records = args
    if not records:
        return None

    best_code = records[0]

    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler="gcc-12", flags=["-O3"])

    try:
        path = f"../../benchmarks/{bench_name}/.binary/"
        gt_asm = disasm.apply(path + name + ".o")

        pred_asm = compiler.apply(best_code, config)
        if pred_asm is None:
            return None

        if gt_asm == pred_asm:
            dist = 0
        else:
            dist = edit_dist(gt_asm, pred_asm)

        return [name, gt_asm, pred_asm, best_code, dist, config]
    except Exception:
        return None


def preprocess(bench_name, fpath, nproc=None, chunksize=4):
    fname = os.path.basename(fpath)
    assert bench_name in fname

    with open(fpath, "r") as f:
        datas = json.load(f)

    tasks = [(bench_name, name, records) for name, records in datas.items()]

    if nproc is None:
        nproc = min(max(1, cpu_count() - 1), 8)

    results = []
    with Pool(processes=nproc) as pool:
        for r in tqdm(
            pool.imap_unordered(_worker, tasks, chunksize=chunksize),
            total=len(tasks)
        ):
            if r is not None:
                results.append(r)

    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench_name", type=str, default="exebench")
  # parser.add_argument("--model", type=str, default="gpt-4o")
    parser.add_argument("--model", type=str, default="DeepSeek-R1-0528")
    parser.add_argument("--nproc", type=int, default=None)
    parser.add_argument("--chunksize", type=int, default=4)
    args = parser.parse_args()

    fpath = f"pdec_decompiled/{args.bench_name}_pdec-1.3b_10_synth.json"
    datas = preprocess(
        args.bench_name,
        fpath,
        nproc=args.nproc,
        chunksize=args.chunksize
    )
    print(f"Preprocessed samples: {len(datas)}")
    to_fix = [x for x in datas if x[-2] > 0]
    print("N to fix: ", len(to_fix))

    results = repair(datas, model=args.model)

    bench_dir = f"../../benchmarks/{args.bench_name}"
    decompile_path = os.path.join(bench_dir, ".decompile")

    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)

    for name, pred, _, _ in results:
        if pred is None:
            continue
        out_path = os.path.join(decompile_path, f"{name}.c")
        with open(out_path, "w") as f:
            f.write(pred)

    print(
        f"Saved to {decompile_path}, "
        f"run python eval.py under {bench_dir} for evaluation."
    )