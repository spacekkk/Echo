import os
import time
import subprocess
import tempfile
import shutil
from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.utils import *
from pdec.configs import *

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
