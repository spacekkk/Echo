import os
import re
import json
from tqdm import tqdm

from pdec.repair import repair
from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *

def preprocess():
    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler = "gcc-12", flags = ["-O3"], strip = False)
    with open("pdec-1.3b-sft_200_eval.json", "r") as f:
        datas = json.load(f)
    new_datas = []
    # Generate the gt asm and pred_asm again due to difference of llvm-objdump
    for name, info in tqdm(datas.items()):
        best_code, best_dist = None, 1
        for code, dist in zip(info["records"], info["dists"]):
            if dist <= best_dist:
                best_code = code
                best_dist = dist
        if best_dist == 0:
            continue
        path = "../../../benchmarks/human_eval/.binary/"
        gt_asm = disasm.apply(path + name + ".o")
        pred_asm = compiler.apply(best_code, config)
        new_datas.append([name, gt_asm, pred_asm, best_code, best_dist, config])
    return new_datas

def repair_tasks():
    datas = preprocess()
    print(len(datas))
  # results = repair(datas, model="gpt-5-mini")
 #  results = repair(datas, model="gpt-4o")
    results = repair(datas, model="DeepSeek-R1-0528")
  # results = repair(datas, model="DeepSeek-V3-0324")
    codes = [x[1] for x in results]
    to_eval = [[x[0], x[1], x[-1].to_str(), y] for x, y in zip(datas, codes)]
    with open("to_eval.json", "w") as f:
        json.dump(to_eval, f, indent=2)

if __name__ == "__main__":
   #find_tasks()
    repair_tasks()




    
