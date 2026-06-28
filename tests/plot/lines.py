#!/usr/bin/env python3
import os
import argparse
import logging
import warnings
from typing import List, Optional, Tuple
from concurrent.futures import ProcessPoolExecutor

from tqdm import tqdm

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.disassembler import DisAssembler


def count_nonempty_lines(text: str) -> int:
    return sum(1 for line in text.splitlines() if line.strip())


def count_all_lines(text: str) -> int:
    return len(text.splitlines())


def read_text_file(path: str) -> str:
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        return f.read()


def _disasm_count_one(args) -> Tuple[str, Optional[int], Optional[str]]:
    task_name, bin_path, count_mode = args

    disasm = DisAssembler()

    try:
        asm = disasm.apply(bin_path)
        if asm is None:
            return task_name, None, "DisAssembler returned None"

        if count_mode == "all":
            n_lines = count_all_lines(asm)
        else:
            n_lines = count_nonempty_lines(asm)

        return task_name, n_lines, None

    except Exception as e:
        return task_name, None, repr(e)


def collect_task_names(bench_dir: str) -> List[str]:
    bin_dir = os.path.join(bench_dir, ".binary")

    if not os.path.isdir(bin_dir):
        raise FileNotFoundError(f"Cannot find binary directory: {bin_dir}")

    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_fnames.sort()

    return [x[:-2] for x in bin_fnames]


def count_c_lines(bench_dir: str, task_name: str, count_mode: str) -> Optional[int]:
    c_path = os.path.join(bench_dir, ".c", f"{task_name}.c")

    if not os.path.exists(c_path):
        print(f"[WARN] missing C file: {c_path}")
        return None

    try:
        code = read_text_file(c_path)
        if count_mode == "all":
            return count_all_lines(code)
        return count_nonempty_lines(code)
    except Exception as e:
        print(f"[WARN] failed to read C file {c_path}: {repr(e)}")
        return None


def get_range(values: List[int]) -> str:
    if not values:
        return "--"

    lo = min(values)
    hi = max(values)

    if lo == hi:
        return str(lo)

    return f"{lo}--{hi}"


def process_benchmark(
    bench_name: str,
    benchmarks_root: str,
    count_mode: str,
    num_workers: Optional[int],
    disasm_chunksize: int,
):
    bench_dir = os.path.join(benchmarks_root, bench_name)

    if not os.path.isdir(bench_dir):
        raise FileNotFoundError(f"Cannot find benchmark directory: {bench_dir}")

    task_names = collect_task_names(bench_dir)

    c_lines = []
    for task_name in task_names:
        n = count_c_lines(bench_dir, task_name, count_mode)
        if n is not None:
            c_lines.append(n)

    bin_tasks = []
    for task_name in task_names:
        bin_path = os.path.join(bench_dir, ".binary", f"{task_name}.o")
        bin_tasks.append((task_name, bin_path, count_mode))

    asm_lines = []
    asm_errors = []

    with ProcessPoolExecutor(max_workers=num_workers) as ex:
        for task_name, n_lines, err in tqdm(
            ex.map(_disasm_count_one, bin_tasks, chunksize=disasm_chunksize),
            total=len(bin_tasks),
            desc=f"Disassembling {bench_name}",
        ):
            if err is not None:
                asm_errors.append((task_name, err))
            elif n_lines is not None:
                asm_lines.append(n_lines)

    if asm_errors:
        print(f"[WARN] {bench_name}: {len(asm_errors)} disassembly failures")
        for task_name, err in asm_errors[:10]:
            print(f"  - {task_name}: {err}")
        if len(asm_errors) > 10:
            print(f"  ... {len(asm_errors) - 10} more")

    return {
        "benchmark": bench_name,
        "num_tasks": len(task_names),
        "c_range": get_range(c_lines),
        "asm_range": get_range(asm_lines),
        "c_min": min(c_lines) if c_lines else None,
        "c_max": max(c_lines) if c_lines else None,
        "asm_min": min(asm_lines) if asm_lines else None,
        "asm_max": max(asm_lines) if asm_lines else None,
    }


def main():
    parser = argparse.ArgumentParser(
        description="Print LaTeX-ready C/assembly line ranges for benchmarks."
    )

    parser.add_argument(
        "-b",
        "--bench",
        nargs="+",
        default=["human_eval", "exebench_real", "synthesis"],
        help="Benchmark names under benchmarks root.",
    )

    parser.add_argument(
        "--benchmarks-root",
        default="../../benchmarks",
        help="Path to benchmarks root directory.",
    )

    parser.add_argument(
        "--count-mode",
        choices=["nonempty", "all"],
        default="nonempty",
        help="Count non-empty lines or all lines. Default: nonempty.",
    )

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=None,
        help="Number of parallel disassembly workers.",
    )

    parser.add_argument(
        "--disasm-chunksize",
        type=int,
        default=1,
        help="Chunksize for ProcessPoolExecutor.map.",
    )

    args = parser.parse_args()

    rows = []

    for bench_name in args.bench:
        row = process_benchmark(
            bench_name=bench_name,
            benchmarks_root=args.benchmarks_root,
            count_mode=args.count_mode,
            num_workers=args.jobs,
            disasm_chunksize=args.disasm_chunksize,
        )
        rows.append(row)

    print("\nLaTeX table rows:")
    print("% Benchmark & C LOC range & Assembly LOC range \\\\")
    for row in rows:
        print(
            f"{row['benchmark']} & "
            f"{row['c_range']} & "
            f"{row['asm_range']} \\\\"
        )

    print("\nLaTeX sentence:")
    parts = []
    for row in rows:
        parts.append(
            f"{row['benchmark']} contains C code with {row['c_range']} lines "
            f"and assembly code with {row['asm_range']} lines"
        )
    print("; ".join(parts) + ".")


if __name__ == "__main__":
    main()