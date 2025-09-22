import re
import os
import json
import math
import editdistance
import subprocess
import tempfile
from glob import glob
from dataclasses import dataclass
from typing import Optional, List
from lift_tools import LiftTools

class Function:
    def __init__(self):
       self.asm = None
       self.predicted = None
       self.ground_truth = None
       self.fpath = None

def get_func_name(ground_truth_ir: str) -> str:
  match = re.search(r'define\s+\S+\s+\S+\s+@(\w+)\s*\(', ground_truth_ir)
  return match.group(1) if match else ""

def save_results(all_distances: dict):
  with open("distances.csv", "w") as f:
    for func, dists in all_distances.items():
      f.write(f"{func}")
      for i in range(len(dists)):
        f.write(f";{dists[i]}")
      f.write("\n")

def get_functions(path):
    funcs = []
    with open(path, 'r') as f:
        results = json.load(f)
        for res in results:
            function = Function()
            function.asm = res['asm']
            function.ground_truth = res["ir"]
            function.fpath = res["c_path"]
            funcs.append(function)
    return funcs

def edit_dist(ground_truth, pred):
    ground_truth = normalize_asm(ground_truth)
    pred = normalize_asm(pred)
    ed = editdistance.eval(ground_truth, pred)
    normalized = ed / (max(len(ground_truth), len(pred)) + 1)
    return normalized

def normalize_asm(asm: str):
    lines = []
    for line in asm.split("\n"):
        if ".file" in line:
            continue
        if ".cfi_startproc" in line:
            continue
        if ".cfi_endproc" in line:
            continue
        if ".ident" in line:
            continue
        lines.append(line)
    return "\n".join(lines)

def dump_asm_pair(asm, asm_pred, pred_name = ".asm_pred.s"):
    with open(".asm.s", "w") as f:
        f.write(asm)
    with open(pred_name, "w") as f:
        f.write(asm_pred)

def ir_to_asm(code: str, opt_level: int = 3):
    with tempfile.NamedTemporaryFile(delete=False, suffix=".ll") as f:
        f.write(code.encode("utf-8"))
        ll_path = f.name
    asm_path = ll_path.replace(".ll", ".s")
    asm, error = None, None
    # Starting from o3
  # result = subprocess.run(
  #     ["llc", "-asm-verbose=false", "-O%d"%opt_level, ll_path, "-o", asm_path],
  #     capture_output=True, text=True
  # )
    # Starting from oz
    result = subprocess.run(
        ["clang", "-fno-verbose-asm", "-S", "-O%d"%opt_level, ll_path, "-o", asm_path],
        capture_output=True, text=True
    )
    if result.returncode != 0:
        error = result.stderr.strip()
    else:
        with open(asm_path, "r") as f:
            asm = f.read()
    if os.path.exists(ll_path):
        os.remove(ll_path)
    if os.path.exists(asm_path):
        os.remove(asm_path)
    return asm, error


def get_lineinfo(asm: str, code: str, opt_level: int = 3):
    tool = LiftTools(code)
    code_with_info = tool.gen_location()
    asm_with_debug, _ = ir_to_asm(code_with_info, opt_level)
    lines = asm.split("\n")
    lines_g = asm_with_debug.split("\n")
    line_info = []
    i, j = 0, 0
    for i in range(len(lines)):
        raw_line = lines[i]
        debug_line = lines_g[j]
        j_prev = j
        while debug_line != raw_line and j < len(lines_g) - 1:
            j += 1
            debug_line = lines_g[j]
        
        if j < len(lines_g) - 1 and j >= 1 and ".loc" in lines_g[j - 1]:
            row_no = lines_g[j - 1].split(" ")[1]
            line_info.append(int(row_no) - 1)
        else:
            j = j_prev + 1
            line_info.append(None)
    return line_info
            
        
    
