import re
import os
import json
import math
import editdistance
import subprocess
import tempfile
from lift_tools import LiftTools
from trusted_lift.targets.x86 import X86Model

x86_br_insts = X86Model().jump_instructions

def dump_asm_pair(asm, asm_pred, pred_name = ".asm_pred.s"):
    with open(".asm.s", "w") as f:
        f.write(asm)
    with open(pred_name, "w") as f:
        f.write(asm_pred)

def line_is_bblabel(line: str):
    return line.startswith(".LBB_")

def line_is_br(line: str):
    if line.startswith(".LBB_"):
        return False
    if ".LBB_" in line:
        return True
    line = line.replace("\t","")
    inst = line.split(" ")[0]
    if inst in x86_br_insts:
        return True
    return False

