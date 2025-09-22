import os
import time
import subprocess
from trusted_lift.utils import *
from trusted_lift.lifter.llm_lifter.llm import LLMLifter
from trusted_lift.lifter.domain_specific.forklift.model import Forklift
from trusted_lift.fixer.fingerprints import *


class Decompiler:
    def __init__(self):
        self.llm_lifter = LLMLifter()
        self.forklift_model = Forklift()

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
           #line_info = get_lineinfo(best_asm, best_pred)
            line_info = []
            return best_asm, best_pred, best_dist, None, line_info
        else:
            return best_asm, best_pred, best_dist, error, []

    
    def decompile(self, asm: str):
        all_dists = []
        preds = self.forklift_model.predict(asm, "")
        best_asm, best_pred, best_dist = None, None, 1
        best_asm, best_pred, best_dist, error, line_info = self.find_best(asm, preds, best_asm, best_pred, best_dist)
        print(error)
        print(best_pred)
        dump_asm_pair(asm, best_asm)
        return best_pred, best_dist
       #preds = self.lifter.lift(asm)
       #print("=====================")
       #best_asm, best_pred, best_dist = None, None, 1
       #for r in range(self.rounds):
       #    best_asm, best_pred, best_dist, error, line_info = self.find_best(asm, preds, best_asm, best_pred, best_dist)
       #    all_dists.append(best_dist)
       #    print(best_pred)
       #    if best_dist == 0:
       #        break
       #    if error != None:
       #        print(error)
       #        preds = self.lifter.fix_syntax(asm, best_pred, error)
       #    else:
       #        preds = self.lifter.fix_semantic(best_asm, best_pred, best_dist)

       #all_dists += [0] * (self.rounds - len(all_dists))
       #return best_pred, all_dists
    