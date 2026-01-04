import os
import time
import subprocess
import tempfile
import shutil
from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.utils import *
from pdec.metric import edit_dist
#from pdec.fixer.rewriter import Rewriter
from pdec.fixer.edits import get_asm_edits
from pdec.model import PDecModel
import multiprocessing as mp
os.environ["TOKENIZERS_PARALLELISM"] = "false"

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

        # Stats
        self.best_pred = None
        self.best_dist = 1
        self.solved = False

        self.info = {
                    "task_name": task_name,
                     "bin_fpath": bin_fpath,
                     "asm"      : self.asm,
                     "records"    : [],
                    }
        
        self.records_per_round = []

    def gen_prevs(self, n_repeats: int):
        if len(self.records_per_round) == 0:
            return [(None, None)] * n_repeats
        else:
            cur_round = len(self.records_per_round) - 1
            return [x for x in self.records_per_round[cur_round]] 

    
    def record(self, round:int, pred: str, error: str, dist: float):
        if dist < self.best_dist:
            self.best_dist = dist
            self.best_pred = pred
        self.info["records"].append((pred, error, dist))
        if round == len(self.records_per_round):
            self.records_per_round.append([])
        self.records_per_round[round].append((pred, error))
        if dist == 0:
            self.solved = True

    
    def find_best(self, k: int):
        best_pred, best_dist = None, 1
        for pred, error, dist in self.info["records"]:
            if dist < best_dist:
                best_pred = pred
                best_dist = dist
        return best_pred, best_dist

def compile(args):
    name, compiler, gt_asm, pred, infer_cfgs = args
    pred_asm, error = compiler.apply(pred, infer_cfgs)
    if pred_asm != None:
        dist = edit_dist(gt_asm, pred_asm)
        error = get_asm_edits(gt_asm, pred_asm) 
    else:
        dist = 1
    return name, pred, error, dist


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
            json.dump(infos, f)

    
    def step(self, n_repeats:int = 1, nproc = 20):
        names, inps, prevs = [], [], []
        for name, instance in self.instances.items():
            if instance.solved:
                continue
            names += [name] * n_repeats
            inps  += [instance.asm] * n_repeats
            prevs += instance.gen_prevs(n_repeats)
        results = self.model.predict_codes(names, inps, prevs)

        # Parallel compile
        args = []
        for name, pred in results:
            instance = self.instances[name]
            args.append([name, instance.compiler, instance.asm, pred, True])
        
        compiled_res = []
        if nproc == 1:
            for arg in tqdm(args):
                compiled_res.append(compile(arg))
        else:
            with mp.Pool(processes=nproc) as pool:
                for out in tqdm(pool.imap_unordered(compile, args), total=len(args)):
                    compiled_res.append(out)
        
        # Record
        for name, pred, error, dist in compiled_res:
            self.instances[name].record(self.round, pred, error, dist) 

        self.round += 1
    
    def predict_codes(self, task_names:list, inps: list, prevs:list = None):
        assert len(task_names) == len(inps)
        return self.model.predict_codes(task_names, inps, prevs)



    