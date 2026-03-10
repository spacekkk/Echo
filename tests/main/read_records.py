
import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)
import json
import time
import argparse
import subprocess
from tqdm import tqdm
import shutil

from pdec.disassembler import DisAssembler
from pdec.utils import *
from pdec.model import PDecModel
from pdec.configs import Config
from pdec.compiler import *
from pdec.decompiler import Decompiler
from pdec.prior.ghidra_prior import gen_ghidra_priors
from pdec.repair import call_llm

if __name__ == "__main__":
    fname = ".exebench_llm4dec-1.3b-v1.5_e2e_1.json"
    fname = ".exebench_llm4dec-1.3b-v2_ref_1.json"
    fname = ".exebench_llm4dec-6.7b-v1.5_e2e_1.json"
    with open(fname, "r") as f:
        res = json.load(f)

    bench_dir = "../../benchmarks/%s"%(fname.split("_")[0].replace(".", ""))

    decompile_path = os.path.join(bench_dir, ".decompile")
    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)
    for name, preds in res.items():
        fpath = os.path.join(decompile_path, f"{name}.c")
        pred = preds[0]
        if pred == None:
            continue
        with open(fpath, "w") as f:
            f.write(pred)
    print(f"Saved to {decompile_path}, run python eval.py under {bench_dir} for evaluation.")