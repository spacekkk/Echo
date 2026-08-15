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
from pdec.llm_query import OfficialLLMModel


# Decompile
ND_MODEL_NAME = "pdec-l"
ND_SERVER = "http://10.200.80.16:8000"

infer_bound = False


def _is_binary_file(path):
    """Return whether path has a supported executable/object file header."""
    try:
        with open(path, "rb") as stream:
            magic = stream.read(4)
    except OSError:
        return False

    return (
        magic == b"\x7fELF"
        or magic[:2] == b"MZ"
        or magic in {
            b"\xfe\xed\xfa\xce",  # Mach-O 32-bit
            b"\xce\xfa\xed\xfe",
            b"\xfe\xed\xfa\xcf",  # Mach-O 64-bit
            b"\xcf\xfa\xed\xfe",
            b"\xca\xfe\xba\xbe",  # Mach-O universal binary
            b"\xbe\xba\xfe\xca",
        }
    )


def get_default_config():
    default_cc = os.environ["DEFAULT_CC"]
    default_cc_flag = os.environ["DEFAULT_CC_FLAG"]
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
        if _is_binary_file(os.path.join(bin_dir, filename))
    ]
    bin_fnames.sort()
    if limit:
        bin_fnames = bin_fnames[:limit]

    if not bin_fnames:
        raise RuntimeError(
            f"No binary files found under {bin_dir}"
        )

    all_task_names = [
        filename.removesuffix(".o")
        if filename.endswith(".o")
        else filename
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


def reset_directory(path: str):
    if os.path.exists(path):
        shutil.rmtree(path)

    os.makedirs(path, exist_ok=True)

def main(argv=None):
    parser = argparse.ArgumentParser(
        description=(
            "PDec pipeline: initial decompile, rule+neural rounds, then "
            "rule+neural+LLM rounds."
        )
    )
    parser.add_argument("-b", "--bench", default="exebench")
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("--phase-1-rounds", type=int, default=10)
    parser.add_argument("--phase-2-rounds", type=int, default=10)
    parser.add_argument("--phase-3-rounds", type=int, default=5)
    parser.add_argument("-k", "--topk", type=int, default=5)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--server", default=ND_SERVER)
    parser.add_argument("--llm-model", default="gpt-5.6-luna")
    parser.add_argument("--llm-workers", type=int, default=30)
    resume_group = parser.add_mutually_exclusive_group()
    resume_group.add_argument(
        "--phase-2-from",
        metavar="JSON",
        help="Resume at Phase 2 from a Phase-1 records JSON.",
    )
    resume_group.add_argument(
        "--phase-3-from",
        metavar="JSON",
        help="Resume at Phase 3 from a Phase-2 records JSON.",
    )

    config_group = parser.add_mutually_exclusive_group()
    config_group.add_argument(
        "--unknown-configs",
        dest="known_configs",
        action="store_false",
        help="Infer compiler configuration from Stage 1 predictions.",
    )
    config_group.add_argument(
        "--known-configs",
        dest="known_configs",
        action="store_true",
        default=True,
        help="Use DEFAULT_CC/DEFAULT_CC_FLAG (default).",
    )

    parser.add_argument("--rule-steps", type=int, default=16)
    parser.add_argument("--rule-timeout", type=int, default=10)
    parser.add_argument("--seed", type=int, default=1234)

    args = parser.parse_args(argv)
    if args.limit < 0:
        parser.error("--limit must be zero or greater")
    if args.topk <= 0:
        parser.error("--topk must be greater than zero")

    repeat = 10
    if repeat % args.topk:
        parser.error(f"--topk must divide the default repeat ({repeat})")
    neural_repeat = repeat // args.topk
    print(args)

    start_phase = 1
    resume_json = None
    if args.phase_2_from:
        start_phase = 2
        resume_json = args.phase_2_from
    elif args.phase_3_from:
        start_phase = 3
        resume_json = args.phase_3_from
    if resume_json and not os.path.isfile(resume_json):
        parser.error(f"checkpoint JSON does not exist: {resume_json}")

    if resume_json:
        bench_dir = f"../../benchmarks/{args.bench}"
        task_names = asms = None
        config = None
        print(f"[config] restoring per-task configs from {resume_json}")
    else:
        bench_dir, task_names, asms = collect_tasks(
            args.bench,
            num_workers=args.jobs,
            limit=args.limit,
        )
        config, cc, cc_flag, _ = get_default_config()
        print(
            f"[config] {cc} {cc_flag}"
            if args.known_configs
            else "[config] unknown"
        )

    llm = OfficialLLMModel(
        model_name=args.llm_model,
        max_workers=args.llm_workers,
    )
    decompiler = Decompiler(
        server=args.server,
        model_name=ND_MODEL_NAME,
    )
    if not resume_json:
        decompiler.set_tasks(
            task_names,
            asms,
            config=config if args.known_configs else None,
        )
    os.makedirs("records", exist_ok=True)
    output_prefix = (
        f"records/{args.bench}_{ND_MODEL_NAME}_pipeline_"
        f"{args.phase_1_rounds}_{args.phase_2_rounds}_"
        f"{args.phase_3_rounds}"
    )
    phase_json_paths = {
        phase: f"{output_prefix}.phase_{phase}.json"
        for phase in range(start_phase, 4)
    }
    decompiler.apply_refinement_pipeline(
        initial_rounds=args.phase_1_rounds,
        rule_neural_rounds=args.phase_2_rounds,
        llm_rounds=args.phase_3_rounds,
        initial_repeats=repeat,
        neural_repair_repeats=neural_repeat,
        llm_repair_repeats=1,
        topk=args.topk,
        neural_model=decompiler.model,
        llm_model=llm,
        initial_model=decompiler.model,
        num_workers=args.jobs,
        rule_max_steps=args.rule_steps,
        rule_timeout_s=args.rule_timeout,
        seed=args.seed,
        start_phase=start_phase,
        resume_json=resume_json,
        resume_limit=args.limit,
        phase_json_paths=phase_json_paths,
    )

    output_json = phase_json_paths[3]
    decompile_path = os.path.join(bench_dir, ".decompile")
    reset_directory(decompile_path)
    decompiler.dump_best_to_decompile(decompile_path)

    print(
        f"Saved records to {output_json} and code to {decompile_path}; "
        f"run python eval.py under {bench_dir} "
        "for evaluation."
    )


if __name__ == "__main__":
    main()
