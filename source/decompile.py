import os
import time
import subprocess
from utils import *
import llvmlite.binding as llvm
from lifter.llm_lifter.llm import LLMLifter
from asm_rewrite import ASMRewriter
from location.fingerprints import BlockFP


class decompiler:
    def __init__(self):
        self.lifter = LLMLifter()
    
    def find_best(self, asm: str, preds: list):
        best_asm, best_pred, best_dist = None, None, 1
        error = None
        dists = []
        errors = []
        for idx, pred in enumerate(preds):
            asm_pred, error = c_to_asm(pred)
            if not error:
                dist = edit_dist(asm, asm_pred)
                if dist < best_dist:
                    best_dist = dist
                    best_asm = asm_pred
                    best_pred = pred
                dists.append(dist)
            else:
                errors.append(error)
        if len(errors) > 0:
            print(errors[0])
        if asm_pred:
            error = None
        print(best_pred)
        print(dists)
        return best_asm, best_pred, best_dist, error

    
    def decompile(self, func, lang_spec = "c"):
        asm = func.asm
        self.llm_lifter.initialize(asm, lang_spec)
        all_dists = []
        preds = self.llm_lifter.lift()
        print("=====================")


        best_asm, best_pred, best_dist, error = self.find_best(asm, preds)
        if best_dist < 1:
            _, _, loc_info = get_asm_with_lineinfo(best_pred)
            bfp0 = BlockFP(asm) 
            bfp = BlockFP(best_asm, loc_info) 
            print("\n".join(bfp0.fingerprint))
            print("====")
            print("\n".join(bfp.fingerprint))
            print(bfp.locations)
        dump_asm_pair(asm, best_asm)
        return best_dist



    
if __name__ == "__main__":
    dec = decompiler()
    functions = get_functions("../tests/data.json")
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
    