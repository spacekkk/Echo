import os
import shutil
import logging
import warnings
import argparse
import shlex
from tqdm import tqdm
from concurrent.futures import ProcessPoolExecutor

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.disassembler import DisAssembler
from pdec.decompiler import Decompiler
from pdec.configs import Config


# Decompile
ND_SERVER = "http://10.200.198.51:8000"
ND_MODEL_NAME = "pdec-nd"

# Repair
NR_SERVER = "http://10.200.198.53:8000"
NR_MODEL_NAME = "pdec-nr"


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def _disasm_one(bin_path: str):
    disasm = DisAssembler()
    try:
        asm = disasm.apply(bin_path)
        return bin_path, asm, None
    except Exception as e:
        return bin_path, None, repr(e)


def parallel_disassemble(bin_paths, num_workers=None, chunksize=1):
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

    asms = [results[p] for p in bin_paths]

    if errors:
        print(f"[WARN] {len(errors)} disassembly failures:")
        for path, err in errors.items():
            print(f"  - {path}: {err}")

    return asms


def collect_tasks(bench_name, num_workers=None, disasm_chunksize=1):
    bench_dir = f"../../benchmarks/{bench_name}"
    bin_dir = os.path.join(bench_dir, ".binary")

    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_fnames.sort()

    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    print("Disassembling binaries ...")
    asms = parallel_disassemble(
        bin_paths,
        num_workers=num_workers,
        chunksize=disasm_chunksize,
    )

    return bench_dir, task_names, asms


def build_paths(
    bench,
    init_repeat,
    init_rounds,
    repair_repeat,
    repair_rounds,
):
    os.makedirs("records", exist_ok=True)

    nd_json = (
        f"records/{bench}_{ND_MODEL_NAME}_{init_repeat}_{init_rounds}_nd.json"
    )
    repair_json = (
        f"records/{bench}_{ND_MODEL_NAME}_{init_repeat}_{init_rounds}"
        f"_{NR_MODEL_NAME}_{repair_repeat}_{repair_rounds}_repair.json"
    )

    return nd_json, repair_json


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench", type=str, default="exebench_real")
    parser.add_argument("--init-repeat", type=int, default=10)
    parser.add_argument("--init-rounds", type=int, default=10)
    parser.add_argument("--repair-repeat", type=int, default=2)
    parser.add_argument("--repair-rounds", type=int, default=10)
    parser.add_argument("-k", "--topk", type=int, default=5)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--disasm-chunksize", type=int, default=1)
    parser.add_argument("--n-gpus", type=int, default=8)
    parser.add_argument("--unknown-configs", action="store_true")
    args = parser.parse_args()
    print(args)

    bench_dir, task_names, asms = collect_tasks(
        args.bench,
        num_workers=args.jobs,
        disasm_chunksize=args.disasm_chunksize,
    )

    decompile_path = os.path.join(bench_dir, ".decompile")

    nd_json, repair_json = build_paths(
        bench=args.bench,
        init_repeat=args.init_repeat,
        init_rounds=args.init_rounds,
        repair_repeat=args.repair_repeat,
        repair_rounds=args.repair_rounds,
    )

    config, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")

    ## Phase 1: neural decompilation
    nd_decompiler = Decompiler(
        server=ND_SERVER,
        model_name=ND_MODEL_NAME,
        n_gpus=args.n_gpus,
    )
    if args.unknown_configs:
        nd_decompiler.set_tasks(task_names, asms)
    else:
        nd_decompiler.set_tasks(task_names, asms, config=config)

    nd_decompiler.apply_neural_decompile(
        n_repeats=args.init_repeat,
        rounds=args.init_rounds,
    )
    nd_decompiler.export_records_json(nd_json)

    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)
    nd_decompiler.dump_best_to_decompile(decompile_path)

    ## Phase 2: neural repair
    repair_decompiler = Decompiler(
        server=NR_SERVER,
        model_name=NR_MODEL_NAME,
        n_gpus=args.n_gpus,
    )
    if args.unknown_configs:
        repair_decompiler.set_tasks(task_names, asms)
    else:
        repair_decompiler.set_tasks(task_names, asms, config=config)

    repair_decompiler.load_records_json(nd_json)
    repair_decompiler.apply_neural_repair(
        topk=args.topk,
        n_repeats=args.repair_repeat,
        rounds=args.repair_rounds,
    )
    repair_decompiler.export_records_json(repair_json)

    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)
    repair_decompiler.dump_best_to_decompile(decompile_path)

    print(
        f"Saved to {decompile_path}, "
        f"run python eval.py under {bench_dir} for evaluation."
    )


if __name__ == "__main__":
    main()