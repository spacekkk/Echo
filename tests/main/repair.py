import os
import re
import json
from tqdm import tqdm

from pdec.repair import repair
from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *

fpath = ".human_eval_pdec-1.3b-sft-it_e2e_10.json"

def preprocess():
    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler = "gcc-12", flags = ["-O3"], strip = False)
    with open(fpath, "r") as f:
        datas = json.load(f)
    new_datas = []
    # Generate the gt asm and pred_asm again due to difference of llvm-objdump
    for name, records in tqdm(datas.items()):
        if len(records) == 0:
            continue
        best_code = records[0]
        path = "../../benchmarks/human_eval/.binary/"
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

def repair_tasks():
    datas = preprocess()
    print(len(datas))
  # results = repair(datas, model="gpt-5-mini")
 #  results = repair(datas, model="gpt-4o")
  # results = repair(datas, model="DeepSeek-R1-0528")
  # results = repair(datas, model="DeepSeek-V3-0324")
    results = repair(datas, model="Qwen3-4B")
    codes = [x[1] for x in results]
    to_eval = [[x[0], x[1], x[-1].to_str(), y] for x, y in zip(datas, codes)]
    with open("to_eval.json", "w") as f:
        json.dump(to_eval, f, indent=2)

if __name__ == "__main__":
   #find_tasks()
    repair_tasks()




    
