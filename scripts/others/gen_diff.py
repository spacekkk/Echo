import os
import difflib
import argparse
import glob

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *


def gen_diff(truth: str, wrong: str):
    return "".join(
        difflib.unified_diff(
            wrong.splitlines(keepends=True),
            truth.splitlines(keepends=True),
            fromfile="pred.asm",
            tofile="truth.asm",
        )
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--tid", type=int, required=True)
    parser.add_argument("--vid", type=int, required=True)
    args = parser.parse_args()

    matches = glob.glob(f"./repair/task_{args.tid}_*")
    matches = [x for x in matches if os.path.isdir(x)]
    assert len(matches) == 1, f"Expected exactly one match, got: {matches}"

    working_dir = matches[0]
    truth_c_path = os.path.join(working_dir, "truth.c")
    pred_c_path = os.path.join(working_dir, f"version_{args.vid}.c")

    with open(truth_c_path, "r") as f:
        truth_c = f.read()
    with open(pred_c_path, "r") as f:
        pred_c = f.read()

    compiler = Compiler()
    config = Config(compiler="gcc-12.3.0", flags=["-O3"])

    pred_asm = compiler.apply(pred_c, config)
    gt_asm = compiler.apply(truth_c, config)

    assert gt_asm is not None
    assert pred_asm is not None

    diff = gen_diff(gt_asm, pred_asm)
    dist = edit_dist(gt_asm, pred_asm)

    print(diff)
    print("Current edit dist:")
    print(dist)
