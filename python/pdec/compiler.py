import os
import argparse
import tempfile
import subprocess
from pdec.utils import *
from pdec.disassembler import DisAssembler
from pdec.configs import *
import shutil

class Compiler:
    def __init__(self, data_info: bool = True):
        self.disassembler = DisAssembler(data_info)
    
    def show_flag(self):
        return self.compiler + " " + " ".join(self.flags)
    
    def infer_cfg(self, code: str):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags, config.is_stripped()
    
    def strip_bin(self, bin_path: str):
        subprocess.run(
            ["strip", "--strip-all", bin_path],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            check=True)
    
    # C -> binary -> assembly
    def apply(self, code: str, config: Config):
        compiler = config.get_compiler_bin()
        flags = config.flags
        strip = config.strip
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
                if strip:
                    self.strip_bin(bin_path)
                # Obtain assembly
                asm = self.disassembler.apply(bin_path)
        return asm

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
    if gt_asm != None and pred_asm != None:
        gt_asm_sketch = gen_asm_sketch(gt_asm)
        pred_asm_sketch = gen_asm_sketch(pred_asm)
        sketch_dist = edit_dist(gt_asm_sketch, pred_asm_sketch)
    else:
        sketch_dist = 1
    return [pred_asm, dist, sketch_dist] 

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
    argparser.add_argument("-s", type=int, default=0)
    argparser.add_argument("-p", type=int, default=0)
    args = argparser.parse_args()

    compiler = Compiler(compiler=args.c, flags=args.f, strip = args.s)
    with open(args.i, "r") as f:
        code = f.read()
    asm = compiler.apply(code)


        


