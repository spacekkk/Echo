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
    def __init__(self, compiler: str = "gcc",
                       flags: list = ["-O3"],
                       strip: bool = False,
                       data_info: bool = True):
        self.flags = flags
        self.compiler = compiler
        self.disassembler = DisAssembler(data_info)
        self.strip = strip
        self.gt_asm = None
    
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
    
    def gen_elf(self, bin_path: str, elf_path: str):
        command = ["gcc", bin_path, "-no-pie", "-o", elf_path, "-nostdlib", "-Wl,--unresolved-symbols=ignore-all",]
        subprocess.run(
            command,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            check=True,
        )
    
    # C -> binary -> assembly
    def apply(self, code: str, 
                    infer_cfgs: bool = False,
                    gen_prior: bool = False):

        if infer_cfgs:
            compiler_name, flags, strip = infer_cfg(code)
            compiler = name2compiler[compiler_name]
        else:
            compiler, flags, strip = self.compiler, self.flags, self.strip

        asm, prior = None, None
        with tempfile.TemporaryDirectory() as workdir:
            code_path = os.path.join(workdir, "task.c")
            bin_path = os.path.join(workdir, "task.o")
            elf_path = os.path.join(workdir, "task.elf")
            with open(code_path, "w") as f:
                f.write(code)
            compile_cmd = [compiler] + flags + ["-c", code_path, "-o", bin_path]
            res = subprocess.run(compile_cmd, capture_output=True, text=True)
            if os.path.exists(bin_path):
                if gen_prior:
                    try:
                        self.gen_elf(bin_path, elf_path)
                        if strip:
                            self.strip_bin(elf_path)
                        prior = gen_ghidra_priors([elf_path])[0]
                    except:
                        prior = None
                if strip:
                    self.strip_bin(bin_path)
                # Obtain assembly
                self.disassembler.apply(bin_path)
                asm = self.disassembler.asm
        return asm, prior
    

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
    asm, prior = compiler.apply(code, gen_prior = args.p)
   #print(asm)
    print(prior)


        


