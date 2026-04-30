import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)
import json
import time
import argparse
import subprocess
import shlex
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
    "llm4dec-1.3b-v2": "http://10.200.80.13:8000",
    "llm4dec-1.3b-v1.5": "http://10.200.80.17:8000",
    "llm4dec-6.7b-v2": "http://10.200.80.13:8000",
    "llm4dec-6.7b-v1.5": "http://10.200.80.17:8000",
}


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def llm4dec_disam(bin_path, func_name="func0"):
    output_file = ".tmp"
    cmd = f'objdump -d {bin_path} > {output_file}.s'
    subprocess.run(cmd, shell=True, check=True)
    input_asm = ''
    with open(output_file + '.s') as f:  # asm file
        asm = f.read()
        tag = '<' + func_name + '>:'
        if tag not in asm:
            raise ValueError(f"Function {func_name} not found")
        asm = tag + asm.split(tag, 1)[1].split('\n\n', 1)[0]
        asm_clean = ""
        asm_sp = asm.split("\n")
        for tmp in asm_sp:
            if len(tmp.split("\t")) < 3 and '00' in tmp:
                continue
            idx = min(len(tmp.split("\t")) - 1, 2)
            tmp_asm = "\t".join(tmp.split("\t")[idx:])   # remove the binary code
            tmp_asm = tmp_asm.split("#")[0].strip()      # remove the comments
            if tmp_asm:
                asm_clean += tmp_asm + "\n"
        input_asm = asm_clean
    return input_asm


def get_asm_and_prior(bin_paths):
    return asms, priors


def dec(bench_dir, name, repeat, rounds):
    bin_dir = os.path.join(bench_dir, ".binary")
    # bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o") and x in ["task_85.o"]]
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    # Generate prompts
    # When repeat > 1, we assume the configuration is known

    before = "# This is the assembly code:\n"
    after = "\n# What is the source code?\n"

    if "v1.5" in name:
        asms = [llm4dec_disam(p) for p in tqdm(bin_paths)]
        priors = [None] * len(asms)
        prompts = [before + a.strip() + after for a in asms] * repeat
    else:
        priors = []
        for path in bin_paths:
            prior_path = path.replace(".binary", ".prior").replace(".o", ".c")
            with open(prior_path, "r") as f:
                priors.append(f.read())
        prompts = [before + a.strip() + after for a in priors] * repeat

    names = task_names * repeat

    disasm = DisAssembler()
    pdec_asms = [disasm.apply(x) for x in tqdm(bin_paths)]

    # Call Model
    print("Querying model ...")

    config, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")

    server = servers[name]
    decompiler = Decompiler(server=server, model_name=name, n_gpus=8)
    decompiler.set_tasks(task_names, pdec_asms, priors)
    decompiler.apply_with_config(names, prompts, config, rounds)
    res = decompiler.get_sorted_preds()
    # print(res[task_names[0]][0])

    # Save results
    os.makedirs("records", exist_ok=True)
    out_file = f"records/.{bench_name}_{name}_{repeat}_{rounds}.json"

    with open(out_file, "w") as f:
        json.dump(res, f, indent=2)

    print(f"Saved to {out_file}")

    decompile_path = os.path.join(bench_dir, ".decompile")
    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)

    os.makedirs(decompile_path, exist_ok=True)

    for task_name, preds in res.items():
        fpath = os.path.join(decompile_path, f"{task_name}.c")
        pred = preds[0]

        if pred is None:
            continue

        with open(fpath, "w") as f:
            f.write(pred)

    print(f"Saved to {decompile_path}, run python eval.py under {bench_dir} for evaluation.")


# -------------------------
# main
# -------------------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-n", "--name", type=str, default="llm4dec-6.7b-v2")
    # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/human_eval")
    parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/synthesis")
    # parser.add_argument("-b", "--bench", type=str, default="../../benchmarks/exebench")
    parser.add_argument("-rt", "--repeat", type=int, default=1)
    parser.add_argument("-rd", "--round", type=int, default=1)

    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, args.repeat, args.round)