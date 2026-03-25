import os
import json
import difflib
from tqdm import tqdm
import shutil
import argparse

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *

def gen_diff(truth:str, wrong:str):
    res = "".join(difflib.unified_diff(
                 wrong.splitlines(keepends=True),
                 truth.splitlines(keepends=True),
                 fromfile="pred.asm",
                 tofile="truth.asm"
                ))
    return res

def preprocess(bench_name, fpath):
    fname = fpath.split("/")[-1]
    assert bench_name in fname

    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler = "gcc-12", flags = ["-O3"])
    with open(fpath, "r") as f:
        datas = json.load(f)
    new_datas = []
    # Generate the gt asm and pred_asm again due to difference of llvm-objdump
    for name, records in tqdm(datas.items()):
        if len(records) == 0:
            continue
        best_code = records[0]
        path = "../../benchmarks/%s/.binary/"%bench_name
        gt_asm = disasm.apply(path + name + ".o")
        pred_asm = compiler.apply(best_code, config)
        if pred_asm == None:
            continue
        assert pred_asm != None
        if gt_asm == pred_asm:
            dist = 0
        else:
            dist = edit_dist(gt_asm, pred_asm)
        c_path = "../../benchmarks/%s/.c/%s.c"%(bench_name, name)
        with open(c_path, "r") as f:
            gt_code = f.read()
        new_datas.append([name, gt_code, gt_asm, records, best_code, pred_asm, dist])
    return new_datas

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
  # parser.add_argument("-b", "--bench_name", type=str, default = "human_eval")
  # parser.add_argument("-b", "--bench_name", type=str, default = "synthesis")
    parser.add_argument("-b", "--bench_name", type=str, default = "exebench")
    args = parser.parse_args()
    fpath = "pdec_decompiled/%s_pdec-1.3b_10.json"%args.bench_name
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
        task_dir = os.path.join(dir_, name + "_%.3f"%round(dist, 3))
        os.makedirs(task_dir, exist_ok=True)
        cnt += 1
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
        with open(os.path.join(task_dir, "asm_diff.s"), "w") as f:
            f.write(gen_diff(gt_asm, best_pred_asm))
    print("Need repair count ", cnt)

