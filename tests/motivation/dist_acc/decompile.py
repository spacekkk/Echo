import os
import json
import time
import argparse
import subprocess
from tqdm import tqdm

from transformers import AutoTokenizer
from vllm import LLM, SamplingParams

from pdec.disassembler import DisAssembler
from pdec.compiler import Compiler

# -------------------------
# e2e disassembly (objdump)
# -------------------------
def llm4dec_disam(bin_path, func_name="func0"):
    output_file = ".tmp"
    cmd = f'objdump -d {bin_path} > {output_file}.s'
    subprocess.run(cmd, shell=True, check=True)

    with open(output_file + ".s") as f:
        asm = f.read()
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


# -------------------------
# common LLM inference
# -------------------------
def run_llm(
    prompts,
    bin_fnames,
    asms,
    priors,
    model_path,
    repeat,
    out_prefix,
    max_new_tokens=4096,
    max_total_tokens=8192,
    n_gpus=8,
):
    base_dir = os.path.dirname(os.path.abspath(__file__))
    model_path = os.path.join(base_dir, model_path)
    tokenizer = AutoTokenizer.from_pretrained(model_path)

    prompts_filtered = [
        (idx, p)
        for idx, p in enumerate(prompts)
        if tokenizer(p, return_tensors="pt")["input_ids"].numel()
        <= max_total_tokens - max_new_tokens
    ] * repeat

    prompts_run = [x[1] for x in prompts_filtered]

    print("Loading model ...")
    client = LLM(
        model=model_path,
        tensor_parallel_size=n_gpus,
        max_model_len=max_total_tokens,
        gpu_memory_utilization=0.85,
    )
    print("Model loaded")

    sampling_params = SamplingParams(
        temperature=0.8,
        max_tokens=max_new_tokens,
    )

    resp = client.generate(prompts_run, sampling_params)
    results = [r.outputs[0].text for r in resp]

    res = {}
    for (idx, _), out in zip(prompts_filtered, results):
        task = bin_fnames[idx].replace(".o", "")
        if task not in res:
            res[task] = {
                "asm": asms[idx],
                "records": [],
            }
            if priors is not None:
                res[task]["prior"] = priors[idx]
        res[task]["records"].append(out)

    out_file = f"{out_prefix}_{repeat}.json"
    with open(out_file, "w") as f:
        json.dump(res, f, indent=2)

    print(f"Saved to {out_file}")

# -------------------------
# ref mode
# -------------------------
def dec_ref(bin_dir, repeat):
    model_path = "../../../models/llm4decompile-1.3b-v2"
    disasm = DisAssembler()
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    print("Disassembling binaries ...")
    asms = [disasm.apply(p) for p in tqdm(bin_paths)]

    print("Generating Ghidra priors ...")
    t0 = time.time()
    priors = gen_ghidra_priors(bin_paths, n_proc=32)
    print("Time used:", time.time() - t0)

    before = "# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    prompts = [before + p.strip() + after for p in priors]

    run_llm(
        prompts=prompts,
        bin_fnames=bin_fnames,
        asms=asms,
        priors=priors,
        model_path=model_path,
        repeat=repeat,
        out_prefix="ref",
    )


# -------------------------
# e2e mode
# -------------------------
def dec_e2e_llm4dec(bin_dir, repeat):
    model_path = "../../../models/llm4decompile-1.3b-v1.5"
  # model_path = "../../../models/llm4dec_6.7b"
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    print("Disassembling binaries (e2e) ...")
    asms = [llm4dec_disam(p, "func0") for p in tqdm(bin_paths)]

    before = "# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    prompts = [before + a.strip() + after for a in asms]

    run_llm(
        prompts=prompts,
        bin_fnames=bin_fnames,
        asms=asms,
        priors=None,
        model_path=model_path,
        repeat=repeat,
        out_prefix="e2e",
    )

def dec_e2e(bin_dir, repeat):
    disasm = DisAssembler()
    model_path = "../../../models/pdec-1.3b-sft-no-sketch"
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    print("Disassembling binaries (e2e) ...")
    asms = [disasm.apply(p) for p in tqdm(bin_paths)]

    before = "What's the source code of the following assembly code:\n"
    prompts = [before + a for a in asms]

    run_llm(
        prompts=prompts,
        bin_fnames=bin_fnames,
        asms=asms,
        priors=None,
        model_path=model_path,
        repeat=repeat,
        out_prefix="e2e",
    )



# -------------------------
# main
# -------------------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bin", type=str, default="../../../benchmarks/human_eval/.binary")
    parser.add_argument("-m", "--mode", choices=["ref", "e2e"], required=True)
    parser.add_argument("-r", "--repeat", type=int, default=200)
    args = parser.parse_args()
    print(args)

    if args.mode == "ref":
        dec_ref(args.bin, args.repeat)
    elif args.mode == "e2e":
        dec_e2e(args.bin, args.repeat)
    else:
        assert 0