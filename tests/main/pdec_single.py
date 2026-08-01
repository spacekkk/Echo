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
ND_MODEL_NAME = "pdec-1.3b"
NR_MODEL_NAME = ND_MODEL_NAME

ND_SERVER = "http://0.0.0.0:8000"
NR_SERVER = ND_SERVER

infer_bound = False


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return (
        config,
        default_cc,
        default_cc_flag,
        default_cc_flags,
    )


def _disasm_one(bin_path: str):
    """
    Disassemble one binary.

    Returns:
        (bin_path, asm, error)

    If disassembly fails or returns None, asm is None and error contains
    the failure reason.
    """
    disasm = DisAssembler(infer_bound=infer_bound)

    try:
        asm = disasm.apply(bin_path)

        if asm is None:
            return (
                bin_path,
                None,
                "DisAssembler.apply returned None",
            )

        return bin_path, asm, None

    except Exception as exc:
        return bin_path, None, repr(exc)


def parallel_disassemble(
    bin_paths,
    num_workers=None,
    chunksize=1,
):
    """
    Disassemble binaries in parallel.

    The returned assembly list preserves the same order as bin_paths.
    Failed tasks appear as None and are filtered later by collect_tasks().
    """
    results = {}
    errors = {}

    if infer_bound:
        # Ghidra headless analysis is relatively expensive.
        num_workers = 16

    with ProcessPoolExecutor(max_workers=num_workers) as executor:
        iterator = executor.map(
            _disasm_one,
            bin_paths,
            chunksize=chunksize,
        )

        for bin_path, asm, err in tqdm(
            iterator,
            total=len(bin_paths),
            desc="Disassembling",
        ):
            results[bin_path] = asm

            if err is not None:
                errors[bin_path] = err
            elif asm is None:
                errors[bin_path] = "assembly is None"

    asms = [
        results.get(bin_path)
        for bin_path in bin_paths
    ]

    if errors:
        print(
            f"[WARN] {len(errors)} disassembly failures:"
        )

        for path, err in errors.items():
            print(f"  - {path}: {err}")

    return asms


def collect_tasks(
    bench_name,
    num_workers=None,
    disasm_chunksize=1,
):
    """
    Collect benchmark binaries and disassemble them.

    Any task whose assembly is None is removed before returning.
    """
    bench_dir = f"../../benchmarks/{bench_name}"
    bin_dir = os.path.join(bench_dir, ".binary")

    if not os.path.isdir(bin_dir):
        raise FileNotFoundError(
            f"Binary directory does not exist: {bin_dir}"
        )

    bin_fnames = [
        filename
        for filename in os.listdir(bin_dir)
        if filename.endswith(".o")
    ]
    bin_fnames.sort()

    if not bin_fnames:
        raise RuntimeError(
            f"No .o files found under {bin_dir}"
        )

    all_task_names = [
        filename.removesuffix(".o")
        for filename in bin_fnames
    ]

    bin_paths = [
        os.path.join(bin_dir, filename)
        for filename in bin_fnames
    ]

    print("Disassembling binaries ...")

    all_asms = parallel_disassemble(
        bin_paths,
        num_workers=num_workers,
        chunksize=disasm_chunksize,
    )

    task_names = []
    asms = []
    skipped = []

    for task_name, bin_path, asm in zip(
        all_task_names,
        bin_paths,
        all_asms,
    ):
        if asm is None:
            skipped.append(
                {
                    "task_name": task_name,
                    "bin_path": bin_path,
                }
            )
            continue

        task_names.append(task_name)
        asms.append(asm)

    print(f"[INFO] total binaries      : {len(bin_paths)}")
    print(f"[INFO] valid assemblies    : {len(asms)}")
    print(f"[INFO] skipped None asm    : {len(skipped)}")

    if skipped:
        print("[WARN] skipped tasks:")

        for item in skipped:
            print(
                f"  - {item['task_name']}: "
                f"{item['bin_path']}"
            )

    if not asms:
        raise RuntimeError(
            "No valid assembly was produced for benchmark "
            f"{bench_name}."
        )

    if len(task_names) != len(asms):
        raise RuntimeError(
            "Internal error: task_names and asms have "
            "different lengths."
        )

    if any(asm is None for asm in asms):
        raise RuntimeError(
            "Internal error: None assembly remained after filtering."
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
        f"records/{bench}_{ND_MODEL_NAME}_"
        f"{init_repeat}_{init_rounds}_nd.json"
    )

    repair_json = (
        f"records/{bench}_{ND_MODEL_NAME}_"
        f"{init_repeat}_{init_rounds}_"
        f"{NR_MODEL_NAME}_{repair_repeat}_"
        f"{repair_rounds}_repair.json"
    )

    return nd_json, repair_json


def reset_directory(path: str):
    if os.path.exists(path):
        shutil.rmtree(path)

    os.makedirs(path, exist_ok=True)


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-b",
        "--bench",
        type=str,
        default="exebench_real",
    )

    parser.add_argument(
        "--init-repeat",
        type=int,
        default=10,
    )

    parser.add_argument(
        "--init-rounds",
        type=int,
        default=10,
    )

    parser.add_argument(
        "--repair-repeat",
        type=int,
        default=2,
    )

    parser.add_argument(
        "--repair-rounds",
        type=int,
        default=10,
    )

    parser.add_argument(
        "-k",
        "--topk",
        type=int,
        default=5,
    )

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=None,
    )

    parser.add_argument(
        "--disasm-chunksize",
        type=int,
        default=1,
    )

    parser.add_argument(
        "--n-gpus",
        type=int,
        default=8,
    )

    parser.add_argument(
        "--unknown-configs",
        action="store_true",
    )

    args = parser.parse_args()
    print(args)

    bench_dir, task_names, asms = collect_tasks(
        args.bench,
        num_workers=args.jobs,
        disasm_chunksize=args.disasm_chunksize,
    )

    print(
        f"[INFO] continuing with "
        f"{len(task_names)} valid tasks."
    )

    decompile_path = os.path.join(
        bench_dir,
        ".decompile",
    )

    nd_json, repair_json = build_paths(
        bench=args.bench,
        init_repeat=args.init_repeat,
        init_rounds=args.init_rounds,
        repair_repeat=args.repair_repeat,
        repair_rounds=args.repair_rounds,
    )

    (
        config,
        default_cc,
        default_cc_flag,
        default_cc_flags,
    ) = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(
        f"[config] DEFAULT_CC_FLAG = "
        f"{default_cc_flag}"
    )
    print(
        f"[config] parsed flags    = "
        f"{default_cc_flags}"
    )

    # ---------------------------------------------------------
    # Phase 1: neural decompilation
    # ---------------------------------------------------------
    nd_decompiler = Decompiler(
        server=ND_SERVER,
        model_name=ND_MODEL_NAME,
        n_gpus=args.n_gpus,
    )

    if args.unknown_configs:
        nd_decompiler.set_tasks(
            task_names,
            asms,
        )
    else:
        nd_decompiler.set_tasks(
            task_names,
            asms,
            config=config,
        )

    nd_decompiler.apply_neural_decompile(
        n_repeats=args.init_repeat,
        rounds=args.init_rounds,
    )

    nd_decompiler.export_records_json(
        nd_json
    )

    reset_directory(decompile_path)

    nd_decompiler.dump_best_to_decompile(
        decompile_path
    )

    # ---------------------------------------------------------
    # Phase 2: neural repair
    # ---------------------------------------------------------
    repair_decompiler = Decompiler(
        server=NR_SERVER,
        model_name=NR_MODEL_NAME,
        n_gpus=args.n_gpus,
    )

    if args.unknown_configs:
        repair_decompiler.set_tasks(
            task_names,
            asms,
        )
    else:
        repair_decompiler.set_tasks(
            task_names,
            asms,
            config=config,
        )

    repair_decompiler.load_records_json(
        nd_json
    )

    repair_decompiler.apply_neural_repair(
        topk=args.topk,
        n_repeats=args.repair_repeat,
        rounds=args.repair_rounds,
    )

    repair_decompiler.export_records_json(
        repair_json
    )

    reset_directory(decompile_path)

    repair_decompiler.dump_best_to_decompile(
        decompile_path
    )

    print(
        f"Saved to {decompile_path}, "
        f"run python eval.py under {bench_dir} "
        "for evaluation."
    )


if __name__ == "__main__":
    main()
