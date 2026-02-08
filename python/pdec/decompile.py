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
from pdec.model import PDecModel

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
    
    def gen_prevs(self, count: int):
        best_record = self.get_record(self.best_pred)
        if best_record == None:
            return [None] * count
        idx, pred, asm, error, dist = best_record
        lines = pred.split("\n")

        epsilon = 0.0
        mutate_cnt = int(epsilon * count)
        random_cnt = count - mutate_cnt
        max_line_no = max(1 , int(0.4 * len(lines)))
        cand_lines = []
        for idx, line in enumerate(lines):
            if "while" in line or "for" in line or "if" in line:
                cand_lines.append(idx)

        prevs = []
        for i in range(mutate_cnt):
           #line_no = random.randint(1, max_line_no)
            if len(cand_lines) == 0:
                prevs.append(None)
            else:
                line_no = random.choice(cand_lines)
                prevs.append("\n".join(lines[:line_no]))
        
        prevs += [None] * random_cnt
        return prevs

    def collect_configs(self, code: str):
        self.info["raw_records"].append(code)
        compiler, flags, strip = infer_cfg(code)
        self.compiler_configs.append(compiler)
        cc_type = get_cc_type(compiler)
        self.flag_configs[cc_type].append(flags)
        self.strip_configs.append(strip)

    # Remove or add a random flag
    def mutate_flags(self, compiler, flags):
      # mutate_funcs = [self.random_rm_flag, self.random_add_flag]
        mutate_funcs = [self.random_rm_flag]
        func = random.choice(mutate_funcs)
        return compiler, func(compiler, flags)
    
    def random_rm_flag(self, compiler, flags):
        cc_type = get_cc_type(compiler)
        to_rm_flags = [x for x in flags if x not in basic_flags[cc_type] and x != "-DNDEBUG"]
        if to_rm_flags == []:
            return flags
        to_rm_flag = random.choice(to_rm_flags)
        res_flags = [x for x in flags if x != to_rm_flag] 
        return res_flags
    
    def random_add_flag(self, compiler, flags):
        cc_type = get_cc_type(compiler)
        unused = [x for x in binary_flags[cc_type] if x not in flags]
        flag = random.choice(unused)
        new_flags = sorted(set(flags + [flag]))
        return new_flags

    def mutate_compiler(self, compiler, flags):
        cc_type = get_cc_type(compiler)
        all_compiler_versions = sorted([x for x in name2compiler if cc_type in x])
        cc_idx = None
        for idx, cc in enumerate(all_compiler_versions):
            if cc == compiler:
                cc_idx = idx
                break
        if cc_idx == 0:
            return all_compiler_versions[1], flags
        elif cc_idx == len(all_compiler_versions) - 1:
            return all_compiler_versions[-2], flags
        else:
            return all_compiler_versions[random.choice([cc_idx - 1, cc_idx + 1])], flags
    

    def synthesize_configs(self, code: str):
        max_synth_times = 100000
        mutate_funcs = [self.mutate_flags, self.mutate_compiler]
        mutate_funcs = [self.mutate_flags]
        configs = set()
        cc_type = get_cc_type(code)
        ori_compiler, ori_flags, ori_strip = infer_cfg(code)

        configs.add((ori_compiler, encode_flags(ori_flags), ori_strip))
        for i in range(self.synth_count // 2 - 1):
            compiler = random.choice(self.compiler_configs)
            flags = random.choice(self.flag_configs[cc_type])
            strip = random.choice(self.strip_configs)
            configs.add((compiler, encode_flags(flags), strip))
        i = 0
        while i < max_synth_times and len(configs) < self.synth_count:
            compiler, flags_encoded, strip = random.choice(list(configs))
            mutate_func = random.choice(mutate_funcs)
            compiler, flags = mutate_func(compiler, decode_flags(flags_encoded))
            configs.add((compiler, encode_flags(flags), strip))
            i += 1
        return [replace_cfg(code, cfg) for cfg in configs]

    
    def record(self, idx:int, pred: str, asm, error: str, dist: float):
        if dist < self.best_dist:
            self.best_dist = dist
            self.best_pred = pred
            self.best_asm = asm
        self.info["records"].append((idx, pred, asm, error, dist))
        if dist == 0:
            self.solved = True
    
    # Get record of specific code
    def get_record(self, code: str):
        for tup in self.info["records"]:
            if tup[1] == code:
                return tup
        return None
    
    def find_best(self, k: int):
        best_pred, best_dist = None, 1
        for idx, pred, asm, error, dist in self.info["records"]:
            if idx >= k:
                continue
            if dist < best_dist:
                assert asm != None
                best_pred = pred
                best_dist = dist
        return best_pred, best_dist


    
