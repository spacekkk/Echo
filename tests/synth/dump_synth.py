import os
import json
import difflib
from tqdm import tqdm
import shutil
import argparse

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.synth.analyze import *

def gen_diff(truth:str, wrong:str):
    res = "".join(difflib.unified_diff(
                 wrong.splitlines(keepends=True),
                 truth.splitlines(keepends=True),
                 fromfile="pred.asm",
                 tofile="truth.asm"
                ))
    return res
from multiprocessing import Pool, cpu_count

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

        c_path = f"../../benchmarks/{bench_name}/.c/{name}.c"
        with open(c_path, "r") as f:
            gt_code = f.read()

        return [name, gt_code, gt_asm, records, best_code, pred_asm, dist]
    except Exception:
        return None


def preprocess(bench_name, fpath, nproc=None, chunksize=4):
    fname = fpath.split("/")[-1]
    assert bench_name in fname

    with open(fpath, "r") as f:
        datas = json.load(f)

    tasks = [(bench_name, name, records) for name, records in datas.items()]

    if nproc is None:
        nproc = min(max(1, cpu_count() - 1), 8)

    results = []
    with Pool(processes=nproc) as pool:
        for r in tqdm(pool.imap_unordered(_worker, tasks, chunksize=chunksize),
                      total=len(tasks)):
            if r is not None:
                results.append(r)

    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
  # parser.add_argument("-b", "--bench_name", type=str, default = "human_eval")
    parser.add_argument("-b", "--bench_name", type=str, default = "synthesis")
  # parser.add_argument("-b", "--bench_name", type=str, default = "exebench")
    args = parser.parse_args()
    fpath = "pdec_decompiled/%s_pdec-1.3b-random_10.json"%args.bench_name
    datas = preprocess(args.bench_name, fpath)

    dir_ = "repair"
    if os.path.exists(dir_):
        shutil.rmtree(dir_)
    os.makedirs(dir_, exist_ok=True)

    cnt = 0
    for tup in datas:
        name, gt_code, gt_asm, preds, best_pred, best_pred_asm, dist = tup
        if gt_asm == best_pred_asm:
            continue
      # if not check_asm_cfg_structure(gt_asm, best_pred_asm):
      #     continue
      # if not check_asm_ops_unordered(gt_asm, best_pred_asm):
      #     continue
      # if not check_asm_ops_ordered(gt_asm, best_pred_asm):
      #     continue
        cnt += 1
        task_dir = os.path.join(dir_, name + "_%.3f"%round(dist, 3))
        os.makedirs(task_dir, exist_ok=True)
        for idx, pred in enumerate(preds):
            if idx > 5:
                continue
            if idx == 0:
                fname = "best_pred.c" 
            else:
                fname = "version_%d.c"%idx 
            with open(os.path.join(task_dir, fname), "w") as f:
                f.write(pred)
        with open(os.path.join(task_dir, "truth.c"), "w") as f:
            f.write(gt_code)
        with open(os.path.join(task_dir, "gt_asm.s"), "w") as f:
            f.write(gt_asm)
        with open(os.path.join(task_dir, "asm_diff.s"), "w") as f:
            f.write(gen_diff(gt_asm, best_pred_asm))
    print("Need repair count ", cnt)

