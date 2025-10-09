import re
import os
import json
import math
import editdistance
import subprocess
import tempfile
from lift_tools import LiftTools

def dump_asm_pair(asm, asm_pred, pred_name = ".asm_pred.s"):
    with open(".asm.s", "w") as f:
        f.write(asm)
    with open(pred_name, "w") as f:
        f.write(asm_pred)
