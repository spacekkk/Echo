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
            cpath = bpath.replace(".binary", ".c").replace(".o", ".c")
            with open(cpath, "r") as f:
                c = f.read()
                c = normalize_c_code(c)
                sketch = gen_sketch(c)

            self.instances[name] = DecompilerInstance(name, bpath, self.save_dir, sketch)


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
            infos.append(instance.info)
        
        with open(os.path.join(self.save_dir, "records.json"), "w") as f:
            json.dump(infos, f, indent = 2)
    
    
    def apply(self, n_repeats:int = 1, rounds = 1, nproc = 32,
                    a: float = 1, b: float = 0.3, c: float = 0.2):
        T = n_repeats * rounds
        for r in range(rounds):
            names, asms, sks = [], [], []
            s = time.time()
            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                names += [name] * n_repeats
                asms  += [instance.asm] * n_repeats
               #sks += instance.sample_k_sks(r/rounds, n_repeats, T)
                sks += [None] * n_repeats
            prompts = [self.model.gen_prompt(simplify_asm(x), sk) for x, sk in zip(asms, sks)]
            codes = self.predict_codes(prompts)
       #    configs = self.synthesize_configs(results)
            configs = [Config(compiler="gcc-12", flags=["-O3"], strip=False)] * len(names)
            args = [(asm, pred, config) for asm, pred, config in zip(asms, codes, configs)]
            c_res = compile_codes(args, n_proc = nproc)
          # self.update_sketches(codes, names, asms, c_res)

            for idx in range(len(names)):
                self.instances[names[idx]].record(codes[idx], c_res[idx][1])
            e = time.time()
            
            print("=== round : %d, time %f"%(r, e - s))
            print(self.calc_metrics())
          # for name, instance in self.instances.items():
          #     print([name, instance.find_best()[1]])
    
    def update_sketches(self, codes: list, names: list,
                              asms: list, c_res: list):
        for code, name, asm, (pred_asm, dist) in zip(codes, names, asms, c_res):
            instance = self.instances[name]
            if pred_asm == None or gen_asm_sketch(asm) != gen_asm_sketch(pred_asm):
                continue
            sketch = gen_sketch(code)
            if sketch not in instance.tree_nodes:
                node = TreeNode(sketch)
                instance.tree_nodes[sketch] = node
            cur_node = instance.tree_nodes[sketch]
            cur_node.rewards.append(1 - dist)

        matched = 0
        for name in self.instances:
            instance = self.instances[name]
            instance.dump_best_sketch()
            if len(instance.tree_nodes) > 1:
                matched += 1
        print("Matched %f"%(matched / len(self.instances)))
    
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
    
    # Extract Code and config part
    def predict_codes(self, prompts: list):
        s = time.time()
        responses =  self.model.predict(prompts)
        print("Predict code time : ", time.time() - s)
        preds = []
        for res in responses:
            if res == None:
                preds.append(res)
                continue
            lines = res.split("\n")
            code_keep, sk_keep = [], []
            for line in lines:
                if "// Config" in line or len(code_keep) > 0:
                    code_keep.append(line)
                else:
                    sk_keep.append(line)
            preds.append("\n".join(code_keep))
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


class TreeNode:
    def __init__(self, key: str):
        self.key = key
        self.rewards = []
        self.count = 1
        self.score = 0
    
    def get_score(self, coe, N, ep = 1e-3):
        if self.rewards != []:
            self.score = sum(self.rewards) / len(self.rewards) + coe * (math.sqrt(math.log(N) / (1 + self.count))) + ep * random.random()
        else:
            assert self.key == sketch_prefix
            self.score = coe * (math.sqrt(math.log(N) / (1 + self.count))) + ep * random.random()
        return self.score



class DecompilerInstance:
    def __init__(self, task_name, bin_fpath, save_dir, sketch_prefix_):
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


        self.root_node = TreeNode(sketch_prefix)
        self.tree_nodes = {sketch_prefix: self.root_node}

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
    
    def dump_best_sketch(self):
        best_score, best_sk = None, None
        scores = []
        for sk, node in self.tree_nodes.items():
            if sk == self.root_node.key:
                continue
            scores.append(round(node.score, 3))
        best_score, best_sk = None, None
        for sk, node in self.tree_nodes.items():
            if node.score == None:
                continue
            score = node.score
            if best_score == None or score > best_score:
                best_score = score
                best_sk = sk
      # print("==")
        print(scores)
      # print(best_sk)
      # print(self.info["task_name"])

    
    def sample_k_sks(self, progress, k: int, N:int, coe = 0.03):
        res = [self.root_node.key] * (k // 2)
        for i in range(k):
            best_score, best_sk = None, None
            for sk, node in self.tree_nodes.items():
                if sk == self.root_node.key:
                    continue
                score = node.get_score(coe, N)
                if best_score == None or score > best_score:
                    best_score = score
                    best_sk = sk
            if best_sk == None:
                best_sk = self.root_node.key
            self.tree_nodes[best_sk].count += 1
            res.append(best_sk)
        return res 

    def collect_configs(self, code: str):
        self.info["raw_records"].append(code)
        compiler, flags, strip = infer_cfg(code)
        self.compiler_configs.append(compiler)
        cc_type = get_cc_type(compiler)
        self.flag_configs[cc_type].append(flags)
        self.strip_configs.append(strip)

    def record(self,  pred: str, dist: float):
        if dist < self.best_dist:
            self.best_dist = dist
            self.best_pred = pred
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


    
