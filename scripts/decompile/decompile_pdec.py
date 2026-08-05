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

ND_SERVER = "http://10.200.80.12:8000"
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


def _disasm_manifest_function(task):
    """
    Disassemble one function selected from a larger ELF image.

    The manifest supplies Ghidra's entry point and complete body ranges, so
    every worker can isolate a function without repeating Ghidra analysis.
    """
    disasm = DisAssembler(
        data_info=True,
        func_name=task["func_name"],
        func_entry=task["entry"],
        func_ranges=task["ranges"],
        infer_bound=True,
    )

    try:
        asm = disasm.apply(task["binary_path"])
        if asm is None:
            return (
                task["task_name"],
                None,
                "DisAssembler.apply returned None",
            )
        lines = asm.splitlines()
        if lines:
            lines[0] = "func0"
            asm = "\n".join(lines).rstrip("\n")
        return task["task_name"], asm, None
    except Exception as exc:
        return task["task_name"], None, repr(exc)


def load_function_manifest(bench_dir):
    manifest_path = os.path.join(bench_dir, "functions.tsv")
    if not os.path.isfile(manifest_path):
        return None

    tasks = []
    seen = set()
    with open(manifest_path, encoding="utf-8") as stream:
        for line_number, raw_line in enumerate(stream, 1):
            line = raw_line.rstrip("\n")
            if not line or line.startswith("#"):
                continue

            fields = line.split("\t")
            if len(fields) != 5:
                raise ValueError(
                    f"{manifest_path}:{line_number}: expected 5 "
                    "tab-separated fields"
                )

            task_name, binary_rel, func_name, entry_text, ranges_text = fields
            if task_name in seen:
                raise ValueError(
                    f"{manifest_path}:{line_number}: duplicate task "
                    f"name {task_name!r}"
                )
            seen.add(task_name)

            binary_path = os.path.abspath(
                os.path.join(bench_dir, binary_rel)
            )
            if not os.path.isfile(binary_path):
                raise FileNotFoundError(
                    f"{manifest_path}:{line_number}: binary does not "
                    f"exist: {binary_path}"
                )

            ranges = []
            for range_text in ranges_text.split(","):
                start_text, end_text = range_text.split("-", 1)
                ranges.append(
                    (int(start_text, 0), int(end_text, 0))
                )
            if not ranges:
                raise ValueError(
                    f"{manifest_path}:{line_number}: no function ranges"
                )

            tasks.append(
                {
                    "task_name": task_name,
                    "binary_path": binary_path,
                    "func_name": func_name,
                    "entry": int(entry_text, 0),
                    "ranges": ranges,
                }
            )

    if not tasks:
        raise RuntimeError(f"No function tasks found in {manifest_path}")
    return tasks


def parallel_disassemble_manifest(
    tasks,
    num_workers=None,
    chunksize=1,
):
    results = {}
    errors = {}
    with ProcessPoolExecutor(max_workers=num_workers) as executor:
        iterator = executor.map(
            _disasm_manifest_function,
            tasks,
            chunksize=chunksize,
        )
        for task_name, asm, err in tqdm(
            iterator,
            total=len(tasks),
            desc="Disassembling functions",
        ):
            results[task_name] = asm
            if err is not None:
                errors[task_name] = err

    if errors:
        print(f"[WARN] {len(errors)} function disassembly failures:")
        for task_name, err in errors.items():
            print(f"  - {task_name}: {err}")

    return [
        results.get(task["task_name"])
        for task in tasks
    ]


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
    limit=0,
):
    """
    Collect benchmark binaries and disassemble them.

    Any task whose assembly is None is removed before returning.
    """
    bench_dir = f"../../benchmarks/{bench_name}"
    manifest_tasks = load_function_manifest(bench_dir)
    if manifest_tasks is not None:
        if limit:
            manifest_tasks = manifest_tasks[:limit]
        print(
            f"Disassembling {len(manifest_tasks)} functions "
            "from functions.tsv ..."
        )
        all_asms = parallel_disassemble_manifest(
            manifest_tasks,
            num_workers=num_workers,
            chunksize=disasm_chunksize,
        )
        task_names = []
        asms = []
        for task, asm in zip(manifest_tasks, all_asms):
            if asm is None:
                continue
            task_names.append(task["task_name"])
            asms.append(asm)

        print(f"[INFO] manifest functions  : {len(manifest_tasks)}")
        print(f"[INFO] valid assemblies    : {len(asms)}")
        print(
            f"[INFO] skipped functions   : "
            f"{len(manifest_tasks) - len(asms)}"
        )
        if not asms:
            raise RuntimeError(
                f"No valid assembly was produced for benchmark "
                f"{bench_name}."
            )
        return bench_dir, task_names, asms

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
    if limit:
        bin_fnames = bin_fnames[:limit]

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

    synth_json = (
        f"records/{bench}_{ND_MODEL_NAME}_"
        f"{init_repeat}_{init_rounds}_"
        f"{NR_MODEL_NAME}_{repair_repeat}_"
        f"{repair_rounds}_repair_synth.json"
    )

    return nd_json, repair_json, synth_json


def reset_directory(path: str):
    if os.path.exists(path):
        shutil.rmtree(path)

    os.makedirs(path, exist_ok=True)


def main(argv=None):
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-b",
        "--bench",
        type=str,
        default="exebench",
    )

    parser.add_argument(
        "--init-repeat",
        type=int,
        default=10,
    )

    parser.add_argument(
        "--init-rounds",
        type=int,
        default=2,
    )

    parser.add_argument(
        "--repair-repeat",
        type=int,
        default=2,
    )

    parser.add_argument(
        "--repair-rounds",
        type=int,
        default=2,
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
        "--server",
        type=str,
        default=ND_SERVER,
        help=(
            "Decompiler server used for both neural decompilation "
            "and repair."
        ),
    )

    parser.add_argument(
        "--limit",
        type=int,
        default=0,
        help="Only decompile the first K tasks (0 means all).",
    )

    config_group = parser.add_mutually_exclusive_group()
    config_group.add_argument(
        "--unknown-configs",
        dest="unknown_configs",
        action="store_true",
        default=True,
        help="Do not provide compiler configuration (default).",
    )
    config_group.add_argument(
        "--known-configs",
        dest="unknown_configs",
        action="store_false",
        help="Provide the compiler configuration to the decompiler.",
    )

    parser.add_argument(
        "--synth-max-steps",
        type=int,
        default=800,
        help="Maximum mutation attempts per Phase 3 seed.",
    )

    parser.add_argument(
        "--synth-timeout",
        type=int,
        default=300,
        help="Phase 3 timeout in seconds per seed.",
    )

    parser.add_argument(
        "--synth-seed",
        type=int,
        default=1234,
    )

    args = parser.parse_args(argv)
    if args.limit < 0:
        parser.error("--limit must be zero or greater")
    print(args)

    bench_dir, task_names, asms = collect_tasks(
        args.bench,
        num_workers=args.jobs,
        disasm_chunksize=args.disasm_chunksize,
        limit=args.limit,
    )

    print(
        f"[INFO] continuing with "
        f"{len(task_names)} valid tasks."
    )

    decompile_path = os.path.join(
        bench_dir,
        ".decompile",
    )

    nd_json, repair_json, synth_json = build_paths(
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
        server=args.server,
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
        server=args.server,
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

### # ---------------------------------------------------------
### # Phase 3: synthesis repair
### # ---------------------------------------------------------
### repair_decompiler.apply_synth_repair(
###     topk=args.topk,
###     num_workers=args.jobs,
###     max_steps=args.synth_max_steps,
###     timeout_s=args.synth_timeout,
###     seed=args.synth_seed,
### )

### repair_decompiler.export_records_json(
###     synth_json
### )

### reset_directory(decompile_path)

### repair_decompiler.dump_best_to_decompile(
###     decompile_path
### )

    print(
        f"Saved to {decompile_path}, "
        f"run python eval.py under {bench_dir} "
        "for evaluation."
    )


if __name__ == "__main__":
    main()
