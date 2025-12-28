import os
import time
import subprocess
import tempfile
import shutil
from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.utils import *
from pdec.lifter.llm_lifter.llm import LLMLifter
from pdec.metric import edit_dist
#from pdec.fixer.rewriter import Rewriter
from pdec.model import PDecModel

class DecompilerInstance:
    def __init__(self, task_name, bin_fpath, save_dir):
        self.folder = save_dir + "/" + task_name
        os.makedirs(self.folder, exist_ok=True)
        bin_path = os.path.join(self.folder, "kernel.o")
        shutil.copy(bin_fpath, bin_path)
        self.compiler = Compiler(self.folder)
        self.compiler.disassembler.apply(bin_path)
        self.asm = self.compiler.disassembler.asm
        self.compiler.gt_asm = self.asm

        # Stats
        self.best_pred = None
        self.best_asm = None
        self.best_dist = 1

        self.info = {
                    "task_name": task_name,
                     "bin_fpath": bin_fpath,
                     "asm"      : self.asm,
                     "records"    : [],
                    }
    
    def record(self, pred: str):
        # Solved
        if self.best_dist == 0:
            return
        asm_pred, error = self.compiler.apply(pred)
        if asm_pred != None:
            dist = edit_dist(self.asm, asm_pred)
            if dist < self.best_dist:
                self.best_dist = dist
                self.best_asm = asm_pred
                self.best_pred = pred
        else:
            dist = 1
        self.info["records"].append((pred, error, dist))
    
    def gen_inps(self, n_repeats:int):
        inps = [self.asm] * n_repeats
        best_pred = "None"
        if self.best_pred != None:
            best_pred = self.best_pred
        prevs = [best_pred] * n_repeats
        return inps, prevs

    def find_best(self, k: int):
        best_pred, best_dist = None, 1
        for pred, error, dist in self.info["records"]:
            if dist < best_dist:
                best_pred = pred
                best_dist = dist
        return best_pred, best_dist

class Decompiler:
    def __init__(self, server: str = "http://localhost:8000",
                        model_name: str = "pdec-1.3b-sft", 
                        n_gpus: int = 1, save_dir = ".tmp"):
        self.model = PDecModel(server, n_gpus)
        self.save_dir = save_dir
    
    def set_tasks(self, task_names: list, bin_fpaths: list):
        assert len(task_names) == len(bin_fpaths)
        self.instances = {}
        for name, bpath in zip(task_names, bin_fpaths):
            self.instances[name] = DecompilerInstance(name, bpath, self.save_dir)
        print("Num instances            :", len(self.instances))
        print("Save dir                 :", self.save_dir)

    def calc_metrics(self, k: int):
        matches = 0; dists = []
        for name, instance in self.instances.items():
            _, dist = instance.find_best(k)
            if dist == 0:
                matches += 1
            dists.append(dist)
        return matches / len(self.instances),\
                sum(dists) / len(self.instances)

    def save(self):
        infos = []
        for name, instance in self.instances.items():
            infos.append(instance.info)
        
        with open(os.path.join(self.save_dir, "records.json"), "w") as f:
            json.dump(infos, f)

    
    def step(self, n_repeats:int = 1):
        names, inps, prevs = [], [], []
        for name, instance in self.instances.items():
            inp, prev = instance.gen_inps(n_repeats)
            names += [name] * n_repeats
            inps += inp
            prevs += prev
        results = self.model.predict_codes(names, inps, prevs)
        for name, pred in tqdm(results):
            self.instances[name].record(pred)
    
    def predict_codes(self, inps: list, prevs:list = None):
        return self.model.predict_codes(inps, prevs)



    