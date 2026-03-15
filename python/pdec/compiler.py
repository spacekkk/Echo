import os
import argparse
import tempfile
import subprocess
from pdec.utils import *
from pdec.disassembler import DisAssembler
from pdec.configs import *
from pdec.prior.ghidra_prior import gen_ghidra_priors
import shutil

class Compiler:
    def __init__(self, data_info: bool = True):
        self.disassembler = DisAssembler(data_info)
    
    def show_flag(self):
        return self.compiler + " " + " ".join(self.flags)
    
    def infer_cfg(self, code: str):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags
    
    # C -> binary -> assembly
    def apply(self, code: str, config: Config, gen_prior:bool = False):
        compiler = config.get_compiler_bin()
        flags = config.flags
        if code == None:
            return None
        asm = None
        with tempfile.TemporaryDirectory() as workdir:
            code_path = os.path.join(workdir, "task.c")
            bin_path = os.path.join(workdir, "task.o")
            with open(code_path, "w") as f:
                f.write(code)
            compile_cmd = [compiler] + flags + ["-c", code_path, "-o", bin_path]
            res = subprocess.run(compile_cmd, capture_output=True, text=True)
            if os.path.exists(bin_path):
                if gen_prior:
                    self.prior = gen_ghidra_priors([bin_path])
                asm = self.disassembler.apply(bin_path)
        return asm
    
    def gen_prior(self, code, config):
        self.apply(code, config, True)
        return self.prior

def compile_(tup):
    gt_asm, pred, config = tup
    compiler = Compiler() 
    try:
        pred_asm  = compiler.apply(pred, config)
    except Exception as ex:
        print(ex)
        pred_asm = None
    if pred_asm != None:
        dist = round(edit_dist(gt_asm, pred_asm), 4)
    else:
        dist = 1
    return [pred_asm, dist] 

def compile_codes(args, n_proc = 32, timeout=30):
    if n_proc == 1:
        res = []
        for arg in tqdm(args):
            res.append(compile_(arg))
    else:
        res = safe_run(n_proc, compile_, args, timeout = timeout)
    return res
    

if __name__ == "__main__":
    argparser = argparse.ArgumentParser()
    argparser.add_argument("-i", type=str)
    argparser.add_argument("-c", type=str, default="gcc")
    argparser.add_argument("-f", nargs="+", type=str, default=["-O3"])
    argparser.add_argument("-p", type=int, default=0)
    args = argparser.parse_args()

    compiler = Compiler(compiler=args.c, flags=args.f)
    with open(args.i, "r") as f:
        code = f.read()
    asm = compiler.apply(code)


        


