import os
import time
import subprocess
from utils import *
from lifter.llm_lifter.llm import LLMLifter
from fixer.fingerprints import *


class decompiler:
    def __init__(self):
        self.lifter = LLMLifter()
        self.rounds = 5
    
    def find_best(self, asm: str, preds: list,
                 best_asm:str, best_pred:str,  best_dist: float):
        dists = []
        for idx, pred in enumerate(preds):
            asm_pred, error = ir_to_asm(pred)
            if not error:
                dist = edit_dist(asm, asm_pred)
                if dist < best_dist:
                    best_dist = dist
                    best_asm = asm_pred
                    best_pred = pred
            else:
                dist = 1
            dists.append(dist)
        print(dists)
        print(best_dist)
        if best_dist < 1:
            line_info = get_lineinfo(best_asm, best_pred)
            return best_asm, best_pred, best_dist, None, line_info
        else:
            return best_asm, best_pred, best_dist, error, []

    
    def decompile(self, func):
        asm = func.asm
        all_dists = []
        preds = self.lifter.lift(asm)
        print("=====================")
        best_asm, best_pred, best_dist = None, None, 1
        for r in range(self.rounds):
            best_asm, best_pred, best_dist, error, line_info = self.find_best(asm, preds, best_asm, best_pred, best_dist)
            all_dists.append(best_dist)
            print(best_pred)
            if best_dist == 0:
                break
            if error != None:
                print(error)
                preds = self.lifter.fix_syntax(asm, best_pred, error)
            else:
                preds = self.lifter.fix_semantic(best_asm, best_pred, best_dist)

        all_dists += [0] * (self.rounds - len(all_dists))
        dump_asm_pair(asm, best_asm)
        return best_dist



    
if __name__ == "__main__":
    dec = decompiler()
    functions = get_functions("../../benchmarks/synthesis/data.json")
    error_cnts = 0
    results = {}
    best_dists = []
    for idx, func in enumerate(functions[1:2]):
        dist = dec.decompile(func)
        best_dists.append(dist)
       #predicted, dists, error = dec.decompile(func)
       #if error:
       #    error_cnts += 1
       #    results[func.fpath] = None
       #else:
       #    results[func.fpath] = (predicted, dists)
        
    print(best_dists)
    with open("results.json", "w", encoding="utf-8") as f:
        json.dump(best_dists, f, ensure_ascii=False, indent=2)
    