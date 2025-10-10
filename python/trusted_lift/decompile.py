import os
import time
import subprocess
import tempfile
import shutil

from trusted_lift.disassembler import DisAssembler
from trusted_lift.compiler import Compiler
from trusted_lift.utils import *
from trusted_lift.lifter.llm_lifter.llm import LLMLifter
from trusted_lift.lifter.domain_specific.slade.model import SladeModel
from trusted_lift.fixer.fingerprints import *
from trusted_lift.metric import edit_dist
from trusted_lift.fixer.cfg_rewrites import CFGRewriter


class Decompiler:
    def __init__(self):
        self.disassembler = DisAssembler()
        self.compiler = Compiler()

        self.llm_lifter = LLMLifter()
     #  self.domain_specific_lm = SladeModel()

        self.cfg_rewriter = CFGRewriter()

        self.rounds = 1

        self.best_pred = None
        self.best_asm = None
        self.best_dist = 1
    
    def get_asm(self, pred: str, idx: int):
        path = os.path.join(self.folder, "kernel_%d.c"%idx)
        with open(path, "w") as f:
            f.write(pred)
        error = self.compiler.apply(path)
        if error:
            return None, error
        self.disassembler.apply(self.compiler.bin_path)
        return self.disassembler.asm, None

    
    def find_best(self, preds: list):
        dists = []
        for idx, pred in enumerate(preds):
            asm_pred, error = self.get_asm(pred, idx)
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
        self.disassembler.apply(bin_path)
        self.asm = self.disassembler.asm
        print("=================================")
        print("Task name            :", task_name)
        print("Binary               :", bin_fpath)
        print("Log dir              :", self.folder)

    
    def apply(self):
        all_dists = []
        error = None
        for r in range(self.rounds):
            # Predict and fix
            preds = self.llm_lifter.predict(self.asm, error, self.best_pred)
            best_pred, error = self.find_best(preds)
            # Completed, early stop
            if self.best_dist == 0:
                break

        # Invalid program
        if self.best_dist == 1:
            best_pred = None
        return best_pred, self.best_dist
    
    def fix(self, log_path: str):
        # Read LLM generated files
        preds = []
        for i in range(10):
            with open(os.path.join(log_path, "kernel_%d.c"%i), "r") as f:
                preds.append(f.read())
        self.find_best(preds)
        self.cfg_rewriter.parse(self.best_pred)
        new_pred = self.cfg_rewriter.remove_early_exit_if()
        if new_pred:
            print(new_pred)
            self.find_best([new_pred])



    