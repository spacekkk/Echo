import os
import time
import subprocess
import tempfile
import shutil

from pdec.compiler import Compiler
from pdec.utils import *
from pdec.lifter.llm_lifter.llm import LLMLifter
from pdec.metric import edit_dist
from pdec.fixer.rewriter import Rewriter
from pdec.lifter.domain_specific.llm4dec.model import LLM4DecModel
from pdec.lifter.domain_specific.pdec.model import PDecModel


class Decompiler:
    def __init__(self, rounds:int = 1,
                       repeat_n: int = 1,
                       n_gpus: int = 1):
        self.rounds = rounds
        self.repeat_n = repeat_n
        self.best_pred = None
        self.best_asm = None
        self.best_dist = 1

        self.model = PDecModel(n_gpus)

    
    def find_best(self, preds: list):
        dists = []
        for pred in preds:
            asm_pred, error = self.compiler.apply(pred)
            if not error:
                dist = edit_dist(self.asm, asm_pred)
                if dist < self.best_dist:
                    self.best_dist = dist
                    self.best_asm = asm_pred
                    self.best_pred = pred
            else:
                dist = 1
            dists.append(dist)
        print("Edit distances   : ", dists)
        print("Current best     : ", self.best_dist)
        if self.best_pred == None:
            return pred, error 
        return self.best_pred, None
    
    def set_task(self, task_name: str, bin_fpath: str):
        self.folder = ".tmp/%s"%task_name
        os.makedirs(self.folder, exist_ok=True)
        bin_path = os.path.join(self.folder, "kernel.o")
        shutil.copy(bin_fpath, bin_path)

        pseudo_fpath = bin_fpath.replace(".o", ".p")
        if self.use_p_code and os.path.exists(pseudo_fpath): 
            pseudo_path = os.path.join(self.folder, "kernel.p")
            shutil.copy(pseudo_fpath, pseudo_path)
            with open(pseudo_path, "r") as f:
                self.p_code = f.read()
        else:
            self.p_code = None
        self.compiler = Compiler(self.folder)
        self.compiler.disassembler.apply(bin_path)
        self.asm = self.compiler.disassembler.asm
        self.compiler.gt_asm = self.asm

        print("=================================")
        print("Task name            :", task_name)
        print("Binary               :", bin_fpath)
        print("Log dir              :", self.folder)
        print("Compiler flag        :", self.compiler.show_flag())

    
    def apply(self):
        all_dists = []
        error = None
        for r in range(self.rounds):
            # Predict and fix
            if self.ds_model != None:
                if self.use_p_code:
                    preds = self.ds_model.predict(self.p_code)
                else:
                    preds = self.ds_model.predict(self.asm)
            else:
                preds = self.llm_lifter.predict(self.asm, error, self.best_pred, self.p_code)
            best_pred, error = self.find_best(preds)
            print(self.best_pred)
            # Completed, early stop
            if self.best_dist == 0:
                break

        for idx, pred in enumerate(preds):
            with open(os.path.join(self.folder, "kernel_%d.c"%idx), "w") as f:
                try:
                    f.write(pred)
                except Exception as ex:
                    print(ex)
                    continue

        # Invalid program
        if self.best_dist == 1:
            best_pred = None
        return best_pred, self.best_dist
    
    def fix(self, log_path: str):
        # Read LLM generated files
        preds = []
        for i in range(5):
            with open(os.path.join(log_path, "kernel_%d.c"%i), "r") as f:
                preds.append(f.read())
        self.find_best(preds)

        # Currently skip all wrong cases
        if self.best_pred == None:
            return 1

        rewriter = Rewriter(self.asm)
        rewriter.apply(self.best_pred, self.best_dist, self.compiler)

        self.best_pred, self.best_dist = rewriter.best_code, rewriter.best_dist
        print("Best idx: ", self.compiler.code_info[self.best_pred]["idx"])
        return self.best_dist
    
    def predict_codes(self, inps: list, prevs:list = None):
        return self.model.predict_codes(inps, prevs)



    