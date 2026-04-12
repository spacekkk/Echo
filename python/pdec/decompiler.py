import os
import time
import json
import math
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
from pdec.prior.ghidra_prior import gen_ghidra_priors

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
        if os.path.exists(save_dir):
            shutil.rmtree(save_dir)
        os.makedirs(save_dir, exist_ok=True)

        self.topk = 5
    
    def set_tasks(self, task_names: list,
                        asms: list, priors: list):
        assert len(task_names) == len(asms)
        assert len(asms) == len(priors)
        self.instances = {}
        
        for name, asm, prior in zip(task_names, asms, priors):
            self.instances[name] = DecompilerInstance(name, asm, prior)

        print("Num instances            :", len(self.instances))
        print("Save dir                 :", self.save_dir)

    def calc_metrics(self, k: int = None):
        matches = 0; dists = []
        for name, instance in self.instances.items():
            _, dist = instance.find_best(k)
            if dist == 0:
                matches += 1
            dists.append(dist)
        return matches / len(self.instances), \
                sum(dists) / len(self.instances)

    def save(self):
        infos = []
        for name, instance in self.instances.items():
            infos.append(instance.gen_info())
        
        with open(os.path.join(self.save_dir, "records.json"), "w") as f:
            json.dump(infos, f, indent = 2)
    
    
    def apply(self, n_repeats:int = 1, rounds = 1, nproc = 32):
        for r in range(rounds):
            names, asms, sks = [], [], []
            priors = []
            s = time.time()
            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                names += [name] * n_repeats
                asms  += [instance.asm] * n_repeats
                sks += [None] * n_repeats
            # Prediction
            prompts = [self.model.gen_prompt(simplify_asm(x), sk) for x, sk in zip(asms, sks)]
            codes = self.predict_codes(prompts)
            self.compile_and_record(names, codes)
            # Cooperative Synth
            self.cooperative_synth(names, codes)
            e = time.time()
            
            print("=== round : %d, time %f"%(r, e - s))
            print(self.calc_metrics())
        self.save()

    def apply_with_config(self, names, prompts, config, rounds, nproc=32): 
        print(len(names))
        for r in range(rounds):
            s = time.time()
            to_do = []
            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                to_do.append(name)

            to_do_prompts = []
            to_do_names = []
            for name, prompt in zip(names, prompts):
                if name not in to_do:
                    continue
                to_do_prompts.append(prompt)
                to_do_names.append(name)

            if len(to_do) == 0:
                break

            # Prediction
            codes = self.predict_codes(to_do_prompts)
            assert(codes[0] != codes[1])
            self.compile_and_record(to_do_names, codes)
            e = time.time()
            
            print("=== round : %d, time %f"%(r, e - s))
            print(self.calc_metrics())
        self.save()
    
    def compile_and_record(self, names, codes):
        # Compile with predicted configs
        task_names = set(names)
     #  configs = [make_config_from_code(code) for code in codes]
        configs = [Config(compiler="gcc-12", flags = ["-O3"]) for _ in codes]
        samples = compile_codes([(self.instances[names[idx]].asm, codes[idx], configs[idx]) for idx in range(len(names))])

        name2samples = {}
        for name, sample in zip(names, samples):
            if sample == None:
                continue
            self.instances[name].add_sample(sample) 
            if name not in name2samples:
                name2samples[name] = []
            name2samples[name].append(sample)
            # For plot optimization curve
            self.instances[name].codes.append(sample.code)
    
    def cooperative_synth(self, names, codes):
        pass
     #  # Rerank configs
     #  args = []
     #  for name in task_names:
     #      topk_codes = self.instances[name].get_topk_codes(self.topk)
     #      new_codes = set([x.code for x in name2samples[name]])
     #      new_configs = set([x.config for x in name2samples[name]])
     #      for code in topk_codes:
     #          for config in new_configs:
     #              args.append((self.instances[name].asm, code, config))
     #  new_samples = compile_codes(args)
     #  for name, sample in zip(names, new_samples):
     #      self.instances[name].samples.add(sample) 
     #  
     #  # Rerank codes
     #  args = []
     #  for name in task_names:
     #      topk_configs = self.instances[name].get_topk_configs(self.topk)
     #      new_codes = set([x.code for x in name2samples[name]])
     #      new_configs = set([x.config for x in name2samples[name]])
     #      for code in new_codes:
     #          for config in topk_configs:
     #              args.append((self.instances[name].asm, code, config))
     #  new_samples = compile_codes(args)
     #  for name, sample in zip(names, new_samples):
     #      self.instances[name].samples.add(sample) 
    
    # Extract Code and config part
    def predict_codes(self, prompts: list):
        s = time.time()
        responses =  self.model.predict(prompts)
        print("Predict code time : ", time.time() - s)
        return responses
    
    def get_bests(self):
        res = {}
        for key, instance in self.instances.items():
            pred, dist = instance.find_best()
            res[key] = pred
        return res
    
    def get_sorted_preds(self):
        res = {}
        for key, instance in self.instances.items():
            res[key] = instance.get_topk_codes(len(instance.codes))
        return res

class DecompilerInstance:
    def __init__(self, task_name, asm, prior):
        self.compiler = Compiler()
        self.asm = asm
        self.task_name = task_name
        self.solved = False

        self.samples = set()
        self.code_score = {}
        self.config_score = {}

        # For plotting
        self.codes = []
    
    def dump(self):
        print("== TOP-%d Configurations: "%self.topk)
        print(self.configs_sorted[:self.topk])

        print("== TOP-%d Codes: "%self.topk)
        for code in self.codes_sorted[:self.topk]:
            print(code)
            print("--")
    
    def gen_info(self):
        info = {
            "task_name"     : self.task_name,
            "asm"           : self.asm,
            "solved"        : self.solved,
            "code_score"    : self.code_score,
        }
        return info
    
    def get_topk_codes(self, k: int):
        tups = [(code, score) for code, score in self.code_score.items()]
        tups = sorted(tups, key = lambda x : -x[1])[:k]
        return [x[0] for x in tups]
    
    def gen_sketches(self, n):
        codes = self.get_topk_codes(n)
        return [gen_sketch(x) for x in codes]

    def get_topk_configs(self, k: int):
        tups = [(config, score) for config, score in self.config_score.items()]
        tups = sorted(tups, key = lambda x : -x[1])[:k]
        return [x[0] for x in tups]
    
    def add_sample(self, sample):
        self.samples.add(sample)
        if sample.dist == 0:
            self.solved = True

        if sample.code not in self.code_score:
            self.code_score[sample.code] = 1 - sample.dist
        else:
            self.code_score[sample.code] = max(self.code_score[sample.code], 1 - sample.dist)

        if sample.config not in self.config_score:
            self.config_score[sample.config] = 1 - sample.dist
        else:
            self.config_score[sample.config] = max(self.config_score[sample.config], 1 - sample.dist)
    
    def find_best(self, k: int = None):
        best_pred, best_dist = None, 1
        for idx, pred in enumerate(self.codes):
            if k != None and idx >= k:
                continue
            score = self.code_score[pred]
            dist = 1 - score
            if dist < best_dist:
                best_pred = pred
                best_dist = dist
        return best_pred, best_dist
    
