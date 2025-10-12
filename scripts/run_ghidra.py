import json
import tempfile
import os
import subprocess
import argparse
from tqdm import tqdm,trange

class Ghidra:
    def __init__(self):
        self.timeout_duration = 60
        script_path = os.path.abspath(__file__)
        script_dir = os.path.dirname(script_path)
        self.ghidra_path = os.path.join(script_dir, "../thirdparty/ghidra_11.4.2_PUBLIC/support/analyzeHeadless")
        self.postscript = os.path.join(script_dir, "ghidra_helper.py")
    
    def gen_pseudo(self, bin_path: str):
        self.output_path = bin_path.replace(".o", ".p")
        tmp_dir = tempfile.TemporaryDirectory() 
        command = [
            self.ghidra_path,
            tmp_dir.name,
            "tmp_proj",
            "-import", bin_path,
            "-postScript", self.postscript, self.output_path,
            "-deleteProject",
        ]
        result = subprocess.run(command, text=True, capture_output=True, check=True)
        with open(self.output_path,'r') as f:
            c_decompile = f.read()
        return c_decompile 

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Lift assembly to C.")
    parser.add_argument("--bin", type = str, required = True)
    args = parser.parse_args()

    generater = Ghidra()
    generater.gen_pseudo(args.bin)

