import os
import time
import json
import subprocess
import tempfile
import shutil
from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.utils import *
from pdec.configs import *
from pdec.metric import edit_dist
from pdec.fixer.edits import get_asm_edits
from pdec.model import PDecModel
from pdec.dec_instance import DecompilerInstance

import random

import multiprocessing as mp
os.environ["TOKENIZERS_PARALLELISM"] = "false"

def compile(args):
    idx, name, compiler, gt_asm, pred, infer_cfgs = args
    try:
        pred_asm, _  = compiler.apply(pred, infer_cfgs)
    except Exception as ex:
        pred_asm = None
    if pred_asm != None:
        dist = edit_dist(gt_asm, pred_asm)
        error = get_asm_edits(gt_asm, pred_asm) 
    else:
        dist = 1
        error = None
    return idx, name, pred, pred_asm, error, dist


class Decompiler:
    def __init__(self, server: str = "http://localhost:8000",
                        model_name: str = "pdec-1.3b-sft", 
                        n_gpus: int = 1, save_dir = ".tmp"):
        self.model = PDecModel(server, model_name, n_gpus)
        self.save_dir = save_dir
        self.round = 0
    
    def set_tasks(self, task_names: list, bin_fpaths: list):
        assert len(task_names) == len(bin_fpaths)
        self.instances = {}
        self.round = 0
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
            json.dump(infos, f, indent = 2)
    
    def compile_results(self, results: list, nproc: int):
        # Parallel compile
        args = []
        for idx, name, asm, pred in results:
            instance = self.instances[name]
            args.append([idx, name, instance.compiler, asm, pred, True])
        compiled_res = []
        if nproc == 1:
            for arg in tqdm(args):
                compiled_res.append(compile(arg))
        else:
            with mp.Pool(processes=nproc) as pool:
                for out in tqdm(pool.imap_unordered(compile, args), total=len(args)):
                    compiled_res.append(out)
        # Record
        for idx, name, pred, asm, error, dist in compiled_res:
            self.instances[name].record(idx, pred, asm, error, dist) 

    
    def step(self, n_repeats:int = 1, nproc = 32):
        names, inps, prevs = [], [], []
        for name, instance in self.instances.items():
            if instance.solved:
                continue
            names += [name] * n_repeats
            inps  += [instance.asm] * n_repeats
            prevs += instance.gen_prevs(n_repeats)
        results = self.model.predict_codes(names, inps, prevs)
        results = self.synthesize_configs(results)
        self.compile_results(results, nproc)
        self.round += 1

        for name, instance in self.instances.items():
            print([name, instance.best_dist])
         #  print(instance.best_pred)

    
    def synthesize_configs(self, results):
        task_results = {}
        for name, asm, pred in results:
            if name not in task_results:
                task_results[name] = []
            idx = len(task_results[name])
            task_results[name].append((idx, name, asm, pred))
            
        for name, asm, pred in results:
            try:
                self.instances[name].collect_configs(pred)
            except Exception as ex:
                continue

        res = []
        for name, vals in task_results.items():
            for val in vals:
                idx, name, asm, pred = val 
                try:
                    res += [(idx, name, asm, x) for x in self.instances[name].synthesize_configs(pred)]
                except Exception as ex:
                    continue
        return res
    
    def apply(self, n_repeats   :int = 10,
                    n_rounds    :int = 5,
                    n_proc      :int = 20):
        for r in range(n_rounds):
            print("--------------------------")
            self.step(n_repeats, n_proc)
            print(self.calc_metrics(n_repeats * (r + 1)))
        
    
    def predict_codes(self, inps: list):
        task_names = ["task_%d"%x for x in range(len(inps))]
        prevs = [None] * len(inps)
        return self.model.predict_codes(task_names, inps, prevs)



    
