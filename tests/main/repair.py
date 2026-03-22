import os
import re
import json
from tqdm import tqdm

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

def preprocess():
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

asm_inst = "\n# What's the source code of the following assembly code:\n"

def call_llm(prompts):
  # model = PDecModel("http://10.200.80.12:8000", "pdec-1.3b-repair", 8)
    model = PDecModel("http://10.200.198.55:8000", "pdec-1.3b-repair", 8)
   #model = PDecModel("http://10.200.198.55:8000", "pdec-1.3b-sft-it", 8)
    return model.predict(prompts)



def pdec_repair(datas):

    def gen_prompt(pred, gt_asm, pred_asm):
     #  sketch = gen_sketch(pred)
        c_norm = normalize_c_code(pred)
        return asm_inst + c_norm + simplify_asm(gt_asm)
     #  return asm_inst + simplify_asm(gt_asm)

    rounds = 20
    res = []
    for idx, tup in enumerate(datas):
        name, gt_asm, pred_asm, pred, dist, config = tup
        res.append((name, pred, pred_asm, dist))
    for r in tqdm(range(rounds)): 
        args = []
        for idx, tup in enumerate(datas):
            name, gt_asm, pred_asm, pred, dist, config = tup
            if dist > 0:
                prompt = gen_prompt(pred, gt_asm, pred_asm)
            else:
                prompt = None
            args.append((prompt))
        codes = call_llm(args)
        # Compile
        args = [] 
        for tup, pred in zip(datas, codes):
            name, gt_asm, _, _, _, config = tup
            args.append([gt_asm, pred, config])
        compile_res = compile_codes(args, 32)
        # Update
        new_tups, res = [], []
        for idx, pred in enumerate(codes):
            pred_asm, dist = compile_res[idx]
            name, gt_asm, old_asm, old, old_dist, config = datas[idx]
            old_dist = round(old_dist, 4)
           #if old_dist != 0 and dist < old_dist:
            if old_dist != 0:
                print([name, dist, old_dist, dist - old_dist])
            if dist >= old_dist:
                dist = old_dist
                pred = old
                pred_asm = old_asm
            new_tups.append([name, gt_asm, pred_asm, pred, dist, config])
            res.append((name, pred, pred_asm, dist))
        datas = new_tups
    return res 


def repair_tasks():
    datas = preprocess()
    print(len(datas))
  # results = repair(datas, model="gpt-5-mini")
 #  results = repair(datas, model="gpt-4o")
  # results = repair(datas, model="DeepSeek-R1-0528")
  # results = repair(datas, model="DeepSeek-V3-0324")
    results = pdec_repair(datas)
    codes = [x[1] for x in results]
    to_eval = [[x[0], x[1], x[-1].to_str(), y] for x, y in zip(datas, codes)]
    print("avg ", sum([x[-1] for x in results]) / len(results))
    with open("to_eval.json", "w") as f:
        json.dump(to_eval, f, indent=2)

if __name__ == "__main__":
   #find_tasks()
    repair_tasks()




    
