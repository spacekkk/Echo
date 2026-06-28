import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)

import json
import argparse
from tqdm import tqdm
import shutil

from pdec.utils import *
from pdec.llm_query import call_llm


def load_priors(bin_paths):
    priors = []
    for path in bin_paths:
        prior_path = path.replace(".binary", ".prior").replace(".o", ".c")
        with open(prior_path, "r") as f:
            priors.append(f.read())
    return priors


def gen_prompts(name, priors):
    print("Generating Prompts from Ghidra priors ...")

    print(priors[0])

    inst = "What's the source code of the following pseudo code:\n"

    add = """

Please include necessary headers.
Please recover the complete C source code from the pseudo code.
Your code should consist of only one function.
Return the corrected program wrapped with ```c  ```.
    """

    prompts = [inst + p.strip() + add for p in priors]
    return prompts


def dec(bench_dir, name, repeat):
    assert repeat == 1

    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    # Load Ghidra priors
    priors = load_priors(bin_paths)

    # Generate prompts using priors instead of asm
    prompts = gen_prompts(name, priors)

    # Call Model
    print("Querying model ...")
    prompts = prompts * repeat
    bin_fnames = bin_fnames * repeat

    args = [(x, "openai_official", name) for x in prompts]
    results = safe_run(64, call_llm, args, timeout=60 * 4)

    res = {}
    for idx, out in enumerate(results):
        task = bin_fnames[idx].replace(".o", "")
        res[task] = [out]

    # Save raw results
    os.makedirs("records", exist_ok=True)
    out_file = f"records/.{bench_name}_{name}_{repeat}_prior.json"
    with open(out_file, "w") as f:
        json.dump(res, f, indent=2)

    print(f"Saved to {out_file}")

    # Save decompiled files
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
    parser.add_argument("-n", "--name", type=str, default="gpt-5.4")
    parser.add_argument("-b", "--bench", type=str, default="human_eval")

    args = parser.parse_args()
    print(args)

    dec("../../benchmarks/%s" % args.bench, args.name, 1)