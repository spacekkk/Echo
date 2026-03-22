import os
import re
import json
from tqdm import tqdm
import shutil

from pdec.repair import repair
from pdec.configs import Config
from pdec.compiler import Compiler, compile_codes
from pdec.utils import *

from pdec.model import PDecModel
from pdec.normalize import normalize_c_code
bench = "human_eval"
#bench = "exebench"
#bench = "synthesis"
fpath = ".%s_pdec-1.3b-sft-it_e2e_10.json"%bench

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
      # if name != "task_29":
      #     continue
        best_code = records[0]
        path = "../../benchmarks/%s/.binary/"%bench
        gt_asm = disasm.apply(path + name + ".o")
        pred_asm = compiler.apply(best_code, config)
        if pred_asm == None:
            continue
        assert pred_asm != None
        if gt_asm == pred_asm:
            dist = 0
        else:
            dist = edit_dist(gt_asm, pred_asm)
        new_datas.append([name, gt_asm, pred_asm, best_code, dist, config])

    return new_datas

if __name__ == "__main__":
    bench_name = "human_eval"
    fpath = "pdec_decompiled/.%s_pdec-1.3b-sft-it_e2e_10.json"%(bench_name)
    datas = preprocess(bench_name, fpath)
    print(len(datas))
  # results = repair(datas, model="gpt-5-mini")
    results = repair(datas, model="gpt-4o")
  # results = repair(datas, model="DeepSeek-R1-0528")
  # results = repair(datas, model="DeepSeek-V3-0324")

    bench_dir = "../../benchmarks/%s"%(bench_name)
    decompile_path = os.path.join(bench_dir, ".decompile")
    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)
    for name, pred, _, _, in results:
        fpath = os.path.join(decompile_path, f"{name}.c")
        if pred == None:
            continue
        with open(fpath, "w") as f:
            f.write(pred)
    print(f"Saved to {decompile_path}, run python eval.py under {bench_dir} for evaluation.")



    
