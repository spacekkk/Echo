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
    
    def infer_cfg(self, code: str):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags
    
    # C -> binary -> assembly
    def apply(self, code: str, config: Config):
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
                asm = self.disassembler.apply(bin_path)
        return asm

class Sample:
    def __init__(self, code: str, config: Config, asm: str, dist: float):
        self.code = code
        self.config = config

        self.asm = asm
        self.dist = dist
    
    def __str__(self):
        return self.config.to_str() + config_end_token + self.code
    
    def __repr__(self):
        return self.__str__()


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
    sample = Sample(pred, config, pred_asm, dist)
    return sample 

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
    args = argparser.parse_args()

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags = ["-O3"])
    with open(args.i, "r") as f:
        code = f.read()
    asm = compiler.apply(code, config, gen_prior=True)
    print(compiler.prior)


        


