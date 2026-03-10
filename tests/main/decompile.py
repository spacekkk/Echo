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
    "pdec-1.3b-sft": "http://10.200.80.16:8000",
    "pdec-1.3b-rl": "http://10.200.80.12:8000",
    "pdec-1.3b-sft-sketch": "http://10.200.80.16:8000",
    "pdec-1.3b-sft-it": "http://10.200.80.12:8000",

    "llm4dec-1.3b-v1.5": "http://10.200.80.16:8000",
    "llm4dec-1.3b-v2": "http://10.200.80.11:8000",
    "llm4dec-6.7b-v1.5": "http://10.200.80.13:8000",
}
llms = [
    "gpt-5-mini",
    "gpt-4o",
    "DeepSeek-R1-0528",
    "DeepSeek-V3-0324",
]

def is_llm4dec(name):
    return "llm4dec" in name

def is_pdec(name):
    return "pdec" in name

def is_llm(name):
    return name in llms

def is_sk2dec(name):
    return "sk2dec" in name

# -------------------------
# e2e disassembly (objdump)
# -------------------------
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

def gen_prompts(name, bin_paths, mode):
    print("Generating Prompts ...")
    if is_llm4dec(name):
        before = "# This is the assembly code:\n"
        after = "\n# What is the source code?\n"
        if mode == "e2e":
            asms = [llm4dec_disam(p) for p in tqdm(bin_paths)]
            prompts = [before + a.strip() + after for a in asms]
        else:
            priors = gen_ghidra_priors(bin_paths, n_proc=32)
            prompts = [before + p.strip() + after for p in priors]
    elif is_llm(name):
        if mode == "e2e":
            asms = [disasm.apply(p) for p in tqdm(bin_paths)]
            inst = "What's the source code of the following assembly code:\n"
            prompts = [inst + p.strip() for p in asms]
        else:
            priors = gen_ghidra_priors(bin_paths, n_proc=32)
            inst = "What's the source code of the following pseudo code:\n"
            prompts = [inst + p for p in priors]
            add = """
Please include necessary headers.
Your code should consist of only one function.
Return the corrected program wrapped with ```c  ```.
            """
            prompts = [x + add for x in prompts]
    else:
        print(f"Model {name} with {mode} mode is not supportted")
        assert 0
    return prompts


def dec(bench_dir, name, repeat, mode):
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
   #bin_fnames = [x for x in bin_fnames if x in ["task_160.o", "task_1.o", "task_10.o", "task_17.o"]]
   #bin_fnames = [x for x in bin_fnames if x in ["task_1.o"]]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]


    # Generate prompts
    bin_fnames = bin_fnames * repeat

    # Call Model
    print("Querying model ...")
    res = {}
    if is_pdec(name):
        server = servers[name]
        decompiler = Decompiler(server = server, model_name = name, n_gpus = 8)
        decompiler.set_tasks(task_names, bin_paths)
        decompiler.apply(n_repeats = repeat, rounds = 20)
        res = decompiler.get_sorted_preds()
    elif name == "ghidra":
        pseudo = gen_ghidra_priors(bin_paths, n_proc = 32)
        res = {}
        for name, pred in zip(task_names, pseudo):
            res[name] = [pred]
    elif not is_llm(name):
        server = servers[name]
        prompts = gen_prompts(name, bin_paths, mode)
        prompts = prompts * repeat
        print(prompts[0])
        model = PDecModel(server, name, 8)
        results = model.predict(prompts, temperature = 0)
        print(results[0])
        for idx, out in enumerate(results):
            task = bin_fnames[idx].replace(".o", "")
            res[task] = [out]
    else:
        prompts = gen_prompts(name, bin_paths, mode)
        prompts = prompts * repeat
        args = [(x, "azure", name) for x in prompts]
        results = safe_run(64, call_llm, args, timeout = 60 * 4)
        for idx, out in enumerate(results):
            task = bin_fnames[idx].replace(".o", "")
            res[task] = [out]

    # Save results
    out_file = f".{bench_name}_{name}_{mode}_{repeat}.json"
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
  # parser.add_argument("-n", "--name", type=str, default = "gpt-4o")
    parser.add_argument("-n", "--name", type=str, default = "DeepSeek-R1-0528")
  # parser.add_argument("-n", "--name", type=str, default = "llm4dec-6.7b-v1.5")
   #parser.add_argument("-n", "--name", type=str, default = "pdec-1.3b-sft-it")
   #parser.add_argument("-n", "--name", type=str, default = "ghidra")
    parser.add_argument("-m", "--mode", type=str, default = "e2e")
    parser.add_argument("-r", "--repeat", type=int, default=1)
  # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/human_eval")
    parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/synthesis")
  # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/exebench")
    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, args.repeat, args.mode)