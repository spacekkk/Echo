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
from pdec.llm_query import call_llm


disasm = DisAssembler()
llms = [
    "gpt-5-mini",
    "gpt-4o",
    "DeepSeek-R1-0528",
    "DeepSeek-V3-0324",
]

def gen_prompts(name, bin_paths):
    print("Generating Prompts ...")
    asms = [disasm.apply(p) for p in tqdm(bin_paths)]
    print(asms[0])
    inst = "What's the source code of the following assembly code:\n"
    add = """
Please include necessary headers.
Your code should consist of only one function.
Return the corrected program wrapped with ```c  ```.
    """
    prompts = [inst + p.strip() + add for p in asms]
    return prompts


def dec(bench_dir, name, repeat):
    assert repeat == 1

    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    # Generate prompts
    bin_fnames = bin_fnames * repeat
    prompts = gen_prompts(name, bin_paths)

    # Call Model
    print("Querying model ...")
    prompts = prompts * repeat
    args = [(x, "azure", name) for x in prompts]
    results = safe_run(64, call_llm, args, timeout = 60 * 4)
    res = {}
    for idx, out in enumerate(results):
        task = bin_fnames[idx].replace(".o", "")
        res[task] = [out]

    # Save results
    os.makedirs("records", exist_ok=True)
    out_file = f"records/.{bench_name}_{name}_{repeat}.json"
    with open(out_file, "w") as f:
        json.dump(res, f, indent=2)
    print(f"Saved to {out_file}")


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


# -------------------------
# main
# -------------------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-n", "--name", type=str, default = "DeepSeek-V3-0324")
    parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/human_eval")
  # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/synthesis")
   #parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/exebench")
    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, 1)