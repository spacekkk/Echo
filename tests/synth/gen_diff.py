import os

import os
import json
import difflib
from tqdm import tqdm
import shutil
import argparse

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *

def gen_diff(truth:str, wrong:str):
    res = "".join(difflib.unified_diff(
                 wrong.splitlines(keepends=True),
                 truth.splitlines(keepends=True),
                 fromfile="pred.asm",
                 tofile="truth.asm"
                ))
    return res


if __name__ == "__main__":
    working_dir = "./repair/task_197_0.039"
    truth_c_path = os.path.join(working_dir, "truth.c")
    pred_c_path = os.path.join(working_dir, "best_pred.c")
    with open(truth_c_path, "r") as f:
        truth_c = f.read()
    with open(pred_c_path, "r") as f:
        pred_c = f.read()


    compiler = Compiler()
    config = Config(compiler = "gcc-12", flags = ["-O3"])

    pred_asm = compiler.apply(pred_c, config)
    gt_asm = compiler.apply(truth_c, config)
    assert gt_asm != None
    assert pred_asm != None

    diff = gen_diff(gt_asm, pred_asm)
    dist = edit_dist(gt_asm, pred_asm)
    print(diff)
    print(dist)