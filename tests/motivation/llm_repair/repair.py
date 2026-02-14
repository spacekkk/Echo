import os
import re
import json
from tqdm import tqdm

from pdec.repair import repair
from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.disassembler import DisAssembler

rec_path = "../dist_acc/pdec-1.3b-sft_200_eval.json"
compiler = Compiler()
config = Config(compiler = "gcc-12", flags = ["-O3"], strip = False)


def find_tasks():
    with open(rec_path, "r") as f:
        data = json.load(f)
    valid_tasks, res = [], []
    for name, info in data.items():
        best_code, best_dist, valid = None, 1, False
        for code, dist, v in zip(info["records"], info["dists"], info["valids"]):
            if dist <= best_dist:
                best_code = code
                best_dist = dist
                valid = v
        if best_dist == 0 or valid:
            valid_tasks.append(name)
            continue
        gt_asm = info["asm"]
        sk1 = gen_asm_sketch(gt_asm)
        asm_ = cc.apply(best_code)
        asm = simplify_asm(asm_)
        sk2 = gen_asm_sketch(asm)
        if sk1 == sk2:
            res.append((name, gt_asm, asm_, best_code, best_dist))
    with open("repair.json", "w") as f:
        json.dump(res, f, indent = 2)

def preprocess():
    with open("repair.json", "r") as f:
        datas = json.load(f)
    # Generate the gt asm and pred_asm again due to difference of llvm-objdump
    disasm = DisAssembler()
    new_datas = []
    for tup in tqdm(datas):
        name, _, _, best_code, best_dist = tup
        path = "../../../benchmarks/human_eval/.binary/"
        gt_asm = disasm.apply(path + name + ".o")
        pred_asm = compiler.apply(best_code, config)
        new_datas.append([name, gt_asm, pred_asm, best_code, best_dist, config])
    return new_datas

def repair_tasks():
    datas = preprocess()
  # codes = repair(datas, model="gpt-5-mini")
 #  codes = repair(datas, model="gpt-4o")
    codes = repair(datas, model="DeepSeek-R1-0528")
  # codes = repair(datas, model="DeepSeek-V3-0324")


if __name__ == "__main__":
   #find_tasks()
    repair_tasks()




    
