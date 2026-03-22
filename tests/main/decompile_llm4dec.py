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
from pdec.repair import call_llm

servers = {
    "llm4dec-1.3b-v2": "http://10.200.80.11:8000",
}

def llm4dec_disam(bin_path):
    output_file = ".tmp"
    cmd = f'objdump -d {bin_path} > {output_file}.s'
    subprocess.run(cmd, shell=True, check=True)
    with open(output_file + ".s") as f:
        asm = f.read()
        line = [x for x in asm.split("\n") if ">:" in x][0]
        m = re.search(r'<([^>]+)>:', line)
        func_name = m.group(1)
        tag = f"<{func_name}>:"
        if tag not in asm:
            raise ValueError(f"Function {func_name} not found")
        asm = tag + asm.split(tag)[-1].split("\n\n")[0]
    asm_clean = ""
    for line in asm.split("\n"):
        if len(line.split("\t")) < 3 and "00" in line:
            continue
        idx = min(len(line.split("\t")) - 1, 2)
        line = "\t".join(line.split("\t")[idx:])
        line = line.split("#")[0].strip()
        asm_clean += line + "\n"
    return asm_clean

def gen_prompts(name, bin_paths):
    print("Generating Prompts ...")
    before = "# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    if "v1.5" in name:
        asms = [llm4dec_disam(p) for p in tqdm(bin_paths)]
        prompts = [before + a.strip() + after for a in asms]
    elif "v2" in name:
        priors = []
        for path in bin_paths:
            prior_path = path.replace(".binary", ".prior").replace(".o", ".c")
            with open(prior_path, "r") as f:
                priors.append(f.read())
        prompts = [before + p.strip() + after for p in priors]
    else:
        assert 0
    return prompts


def dec(bench_dir, name, repeat):
    assert repeat == 1
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    # Generate prompts
    bin_fnames = bin_fnames
    prompts = gen_prompts(name, bin_paths)

    # Call Model
    print("Querying model ...")
    server = servers[name]
    model = PDecModel(server, name, 8)
    results = model.predict(prompts, temperature = 0)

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
    parser.add_argument("-n", "--name", type=str, default = "llm4dec-1.3b-v2")
   #parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/human_eval")
  # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/synthesis")
    parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/exebench")
    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, 1)