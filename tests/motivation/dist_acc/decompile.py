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
from pdec.utils import simplify_asm, gen_sketch
from pdec.model import PDecModel

#server = "http://localhost:8000"
#sft
server = "http://10.200.80.17:8000"
#sketch
server = "http://10.200.80.13:8000"
server = "http://10.200.198.53:8000"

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
# ref mode
# -------------------------
def dec_ref(bin_dir, repeat):
    assert 0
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


def dec_e2e(bin_dir, name, repeat):
    disasm = DisAssembler()
    model_path = "../../../models/pdec-1.3b-sft"
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
 #  bin_fnames = [x for x in list(bin_fnames) if "task_10.o" in x]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    sketches = []
    for bfname in bin_fnames:
        cfname = bfname.replace(".o", ".c")
        with open(os.path.join(bin_dir.replace(".binary", ".c"), cfname), "r") as f:
            sketch = gen_sketch(f.read())
            sketches.append(sketch)

    model = PDecModel(server, name, 8)

    # Generate prompts
    print("Disassembling binaries (e2e) ...")
    if "llm4dec" in name:
        asms = [llm4dec_disam(p, "func0") for p in tqdm(bin_paths)]
        before = "# This is the assembly code:\n"
        after = "\n# What is the source code?\n"
        prompts = [before + a.strip() + after for a in asms]
    elif "pdec" in name:
        asms_ = [disasm.apply(p) for p in tqdm(bin_paths)]
        asms = [simplify_asm(x) for x in asms_]
        before = "What's the source code of the following assembly code:\n"
        prompts = [before + a for a in asms]
    else:
        assert 0
    
    prompts = prompts * repeat

    # Call llm
    results = model.predict(prompts)

    # Save results
    res = {}
    bin_fnames = bin_fnames * repeat
    asms = asms * repeat
    for idx, out in enumerate(results):
        task = bin_fnames[idx].replace(".o", "")
        if task not in res:
            res[task] = {"asm": asms[idx], "records": [],}
        res[task]["records"].append(out)

    out_file = f"{name}_{repeat}.json"
    with open(out_file, "w") as f:
        json.dump(res, f, indent=2)


# -------------------------
# main
# -------------------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-n", "--name", type=str, default = "pdec-1.3b-sft")
    parser.add_argument("-r", "--repeat", type=int, default=200)
    parser.add_argument("-m", "--mode", choices=["ref", "e2e"], default="e2e")
    parser.add_argument("-b", "--bin", type=str, default="../../../benchmarks/human_eval/.binary")
    args = parser.parse_args()
    print(args)

    if args.mode == "ref":
        dec_ref(args.bin, args.name, args.repeat)
    elif args.mode == "e2e":
        dec_e2e(args.bin, args.name, args.repeat)
    else:
        assert 0