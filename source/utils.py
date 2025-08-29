import re
import os
import json
import math
import editdistance
from glob import glob
from dataclasses import dataclass
from typing import Optional, List

class Function:
    def __init__(self):
       self.asm = None
       self.predicted = None
       self.ground_truth = None
       self.fpath = None

def normalize_structs(llvm_ir):
    if not llvm_ir:
        return llvm_ir
    struct_dict = {}
    counter = 0
    normalized_ir = ""
    struct_pattern = re.compile(r"(%struct\.[a-zA-Z0-9_]+)")
    for line in llvm_ir.split("\n"):
        for match in struct_pattern.findall(line):
            if match not in struct_dict:
                struct_dict[match] = f"%struct.struct{counter}"
                counter += 1
        normalized_line = struct_pattern.sub(lambda m: struct_dict.get(m.group(1), m.group(1)), line)
        normalized_ir += normalized_line + "\n"
    return normalized_ir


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

def lexical_difference(ground_truth, pred):
    def edit_distance(gt, out):
        return editdistance.distance(gt, out)
    ed = edit_distance(ground_truth, out=pred)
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
       lines.append(line)
    return "\n".join(lines)