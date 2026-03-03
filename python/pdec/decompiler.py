import os
import time
import json
import subprocess
import tempfile
import shutil
from tqdm import tqdm
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)

from pdec.compiler import *
from pdec.utils import *
from pdec.configs import *
from pdec.model import PDecModel

import warnings
warnings.filterwarnings("ignore", category=FutureWarning, module="torch.cuda")

import random

import multiprocessing as mp
os.environ["TOKENIZERS_PARALLELISM"] = "false"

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

    def calc_metrics(self, k: int = None):
        matches = 0; dists = []
        sk_matches = 0
        for name, instance in self.instances.items():
            _, dist = instance.find_best(k)
            if dist == 0:
                matches += 1
            if len(instance.cur_best_sketches) > 1:
                sk_matches += 1
            dists.append(dist)
        return matches / len(self.instances), sk_matches / len(self.instances), \
                sum(dists) / len(self.instances)

    def save(self):
        infos = []
        for name, instance in self.instances.items():
            infos.append(instance.info)
        
        with open(os.path.join(self.save_dir, "records.json"), "w") as f:
            json.dump(infos, f, indent = 2)
    
    
    def apply(self, n_repeats:int = 1, rounds = 1, nproc = 32):
        for r in range(rounds):
            names, asms, sks = [], [], []
            s = time.time()
            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                names += [name] * n_repeats
                asms  += [instance.asm] * n_repeats
                sks += [random.choice(list(instance.cur_best_sketches))] * n_repeats
               #sks += [None] * n_repeats
          # sks = self.mask_sketches(sks)
            prompts = [self.model.gen_prompt(simplify_asm(x), sk) for x, sk in zip(asms, sks)]
            codes = self.predict_codes(prompts)
       #    configs = self.synthesize_configs(results)
            configs = [Config(compiler="gcc-12", flags=["-O3"], strip=False)] * len(names)
            args = [(asm, pred, config) for asm, pred, config in zip(asms, codes, configs)]
            c_res = compile_codes(args, n_proc = nproc)

            for idx in range(len(names)):
                self.instances[names[idx]].record(codes[idx], c_res[idx][1], c_res[idx][2])
            e = time.time()
            
            print("=== round : %d, time %f"%(r, e - s))
            print(self.calc_metrics())
            print(len(self.instances))

       #for name, instance in self.instances.items():
       #    print([name, instance.best_dist])
       # #  print(instance.best_pred)

    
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
    
    def mask_sketches(self, sks):
        res = []
        for sk in sks:
            if sk == None:
                res.append(sk)
            else:
                actions = ["ignore", "partial", "full"]
                action = random.choice(actions) 
                lines = sk.split("\n")
                if action == "ignore" or len(lines) <= 1:
                    sk = None
                elif action == "partial":
                    keep_cnt = random.choice(list(range(1,len(lines))))
                    keep_lines = lines[: keep_cnt]
                    sk = "\n".join(keep_lines)
                res.append(sk)
        return res
    
    # Extract Code and config part
    def predict_codes(self, prompts: list):
        responses =  self.model.predict(prompts)
        preds = []
        for res in responses:
            if res == None:
                preds.append(res)
                continue
            lines = res.split("\n")
            keep = []
            for line in lines:
                if "// Config" in line or len(keep) > 0:
                    keep.append(line)
            pred = "\n".join(keep)
            preds.append(pred)
        return preds
            

    
    def get_bests(self):
        res = {}
        for key, instance in self.instances.items():
            pred, dist = instance.find_best()
            res[key] = pred
        return res
    
    def get_sorted_preds(self):
        res = {}
        for key, instance in self.instances.items():
            records = sorted(instance.info["records"], key = lambda x : x[1])
            res[key] = [x[0] for x in records]
        return res



class DecompilerInstance:
    def __init__(self, task_name, bin_fpath, save_dir):
        self.folder = save_dir + "/" + task_name
        os.makedirs(self.folder, exist_ok=True)
        bin_path = os.path.join(self.folder, "kernel.o")
        shutil.copy(bin_fpath, bin_path)
        self.compiler = Compiler()
        self.compiler.disassembler.apply(bin_path)
        self.asm = self.compiler.disassembler.asm
        self.compiler.gt_asm = self.asm

        self.synth_count = 4

        # Stats
        self.best_pred = None
        self.best_asm = None
        self.best_dist = 1
        self.solved = False
        self.cur_best_sketches = set([None])

        self.info = {
                    "task_name": task_name,
                     "bin_fpath": bin_fpath,
                     "asm"      : self.asm,
                     "records"    : [],
                     "raw_records": [],
                    }

        # Configs
        self.compiler_configs = []
        self.strip_configs = []
        self.flag_configs = {}
        for compiler in compiler_types:
            self.flag_configs[compiler] = []
    
    def collect_configs(self, code: str):
        self.info["raw_records"].append(code)
        compiler, flags, strip = infer_cfg(code)
        self.compiler_configs.append(compiler)
        cc_type = get_cc_type(compiler)
        self.flag_configs[cc_type].append(flags)
        self.strip_configs.append(strip)

    def record(self,  pred: str, dist: float, sk_dist: float):
        if dist < self.best_dist:
            self.best_dist = dist
            self.best_pred = pred
            if sk_dist == 0:
                self.cur_best_sketches.add(gen_sketch(pred))
        self.info["records"].append((pred, dist))
        if dist == 0:
            self.solved = True
    
    # Get record of specific code
    def get_record(self, code: str):
        for tup in self.info["records"]:
            if tup[0] == code:
                return tup
        return None
    
    def find_best(self, k: int = None):
        best_pred, best_dist = None, 1
        for idx, (pred, dist) in enumerate(self.info["records"]):
            if k != None and idx >= k:
                continue
            if dist < best_dist:
                best_pred = pred
                best_dist = dist
        return best_pred, best_dist


    
