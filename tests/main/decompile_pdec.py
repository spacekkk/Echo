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


disasm = DisAssembler()
servers = {
  # "pdec-1.3b": "http://10.200.80.11:8000",
    "pdec-1.3b": "http://localhost:8000",
}

def dec(bench_name, name, repeat):
    bench_dir = "../../benchmarks/%s"%bench_name 
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_fnames = [x for x in bin_fnames if x in ["task_10.o", "task_17.o", "task_160.o"]]

    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]


    # Generate prompts
    names = task_names * repeat
    asms = [disasm.apply(x) for x in tqdm(bin_paths)] * repeat
    priors = [None] * len(asms)

    # Call Model
    print("Querying model ...")
    server = servers[name]
    decompiler = Decompiler(server = server, model_name = name, n_gpus = 8)
    decompiler.set_tasks(names, asms, priors)
    decompiler.apply(n_repeats = repeat, rounds = 2)
    res = decompiler.get_sorted_preds()

    # Save results
    os.makedirs("records", exist_ok=True)
    out_file = f"records/{bench_name}_{name}_{repeat}.json"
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
    parser.add_argument("-n", "--name", type=str, default = "pdec-1.3b")
<<<<<<< HEAD
    parser.add_argument("-r", "--repeat", type=int, default=4)
    parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/human_eval")
  # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/synthesis")
   #parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/exebench")
=======
    parser.add_argument("-r", "--repeat", type=int, default=10)
    parser.add_argument("-b", "--bench", type=str, default="human_eval")
  # parser.add_argument("-b", "--bench", type=str, default="synthesis")
   #parser.add_argument("-b", "--bench", type=str, default="exebench")
>>>>>>> ed9bcb2 (Data for analysis)
    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, args.repeat)