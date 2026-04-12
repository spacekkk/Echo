import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)

import json
import argparse
import shutil
from tqdm import tqdm
from concurrent.futures import ProcessPoolExecutor

from pdec.disassembler import DisAssembler
from pdec.utils import *
from pdec.model import PDecModel
from pdec.configs import Config
from pdec.compiler import *
from pdec.decompiler import Decompiler
from pdec.prior.ghidra_prior import gen_ghidra_priors
from pdec.repair import call_llm


servers = {
    "pdec-1.3b-rl": "http://10.200.80.108:8000",
    "pdec-1.3b-random": "http://10.200.80.111:8000",
    "pdec-1.3b": "http://10.200.80.17:8000",
    # "pdec-1.3b": "http://localhost:8000",
}


def _disasm_one(bin_path: str):
    """
    Worker function for parallel disassembly.
    Create a local DisAssembler per process to avoid shared-state issues.
    """
    disasm = DisAssembler()
    try:
        asm = disasm.apply(bin_path)
        return bin_path, asm, None
    except Exception as e:
        return bin_path, None, repr(e)


def parallel_disassemble(bin_paths, num_workers=None, chunksize=1):
    """
    Parallel disassemble while preserving input order.
    """
    results = {}
    errors = {}

    with ProcessPoolExecutor(max_workers=num_workers) as ex:
        for bin_path, asm, err in tqdm(
            ex.map(_disasm_one, bin_paths, chunksize=chunksize),
            total=len(bin_paths),
            desc="Disassembling",
        ):
            if err is not None:
                errors[bin_path] = err
            results[bin_path] = asm

    # restore original order
    asms = [results[p] for p in bin_paths]

    if errors:
        print(f"[WARN] {len(errors)} disassembly failures:")
        for path, err in errors.items():
            print(f"  - {path}: {err}")

    return asms


def dec(bench_name, name, repeat, num_workers=None):
    bench_dir = f"../../benchmarks/{bench_name}"
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    # bin_fnames = [x for x in bin_fnames if x in ["task_10.o", "task_17.o", "task_160.o"]]

    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    # Parallel disassembly
    print("Disassembling binaries ...")
    asms_once = parallel_disassemble(bin_paths, num_workers=num_workers)

    # Generate prompts
    names = task_names * repeat
    asms = asms_once * repeat
    priors = [None] * len(asms)

    # Call Model
    print("Querying model ...")
    server = servers[name]
    decompiler = Decompiler(server=server, model_name=name, n_gpus=8)
    decompiler.set_tasks(names, asms, priors)
    decompiler.apply(n_repeats=repeat, rounds=20)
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

    for task_name, preds in res.items():
        fpath = os.path.join(decompile_path, f"{task_name}.c")
        pred = preds[0]
        if pred is None:
            continue
        with open(fpath, "w") as f:
            f.write(pred)

    print(f"Saved to {decompile_path}, run python eval.py under {bench_dir} for evaluation.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-n", "--name", type=str, default="pdec-1.3b")
    parser.add_argument("-r", "--repeat", type=int, default=10)
    parser.add_argument("-j", "--jobs", type=int, default=None,
                        help="Number of parallel disassembly workers")
   #parser.add_argument("-b", "--bench", type=str, default="human_eval")
    parser.add_argument("-b", "--bench", type=str, default="synthesis")
   #parser.add_argument("-b", "--bench", type=str, default="exebench")
    args = parser.parse_args()
    print(args)

    dec(args.bench, args.name, args.repeat, num_workers=args.jobs)