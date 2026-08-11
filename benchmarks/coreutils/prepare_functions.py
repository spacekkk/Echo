#!/usr/bin/env python3
"""Discover, disassemble, measure, and sample coreutils functions."""

from __future__ import annotations

import argparse
import math
import os
import random
import re
import sys
from concurrent.futures import (
    FIRST_COMPLETED,
    ProcessPoolExecutor,
    as_completed,
    wait,
)
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]
PYTHON_ROOT = REPO_ROOT / "python"
if str(PYTHON_ROOT) not in sys.path:
    sys.path.insert(0, str(PYTHON_ROOT))

from elftools.elf.elffile import ELFFile  # noqa: E402
from pdec.disassembler import DisAssembler  # noqa: E402


FUN_PATTERN = re.compile(r"^FUN_[0-9A-Fa-f]+$")


def is_elf_executable(path: Path) -> bool:
    try:
        with path.open("rb") as stream:
            elf = ELFFile(stream)
            return elf["e_type"] in ("ET_EXEC", "ET_DYN")
    except Exception:
        return False


def safe_binary_name(name: str) -> str:
    result = re.sub(r"[^A-Za-z0-9_.-]+", "_", name)
    return result or "binary"


def discover_one(args):
    binary, ghidra_root = args
    functions = DisAssembler(
        ghidra_root=str(ghidra_root),
    ).discover_functions(str(binary))
    return str(binary), [
        function
        for function in functions
        if FUN_PATTERN.fullmatch(function["name"])
    ]


def disassemble_one(task):
    disasm = DisAssembler(
        data_info=True,
        func_name=task["function_name"],
        func_entry=task["entry"],
        func_ranges=task["ranges"],
        infer_bound=True,
        ghidra_root=task["ghidra_root"],
    )
    asm = disasm.apply(task["binary_path"])
    if asm is None:
        raise RuntimeError("DisAssembler.apply returned None")
    lines = asm.splitlines()
    if lines:
        lines[0] = "func0"
    asm = "\n".join(lines).rstrip("\n") + "\n"
    return task["task_name"], asm


def manifest_line(task) -> str:
    ranges = ",".join(
        f"{start:#x}-{end:#x}" for start, end in task["ranges"]
    )
    return (
        f"{task['task_name']}\t{task['binary_rel']}\t"
        f"{task['function_name']}\t{task['entry']:#x}\t{ranges}\n"
    )


def write_manifest(path: Path, tasks) -> None:
    with path.open("w", encoding="utf-8") as stream:
        stream.write(
            "# task_name\tbinary\tfunction_name\tentry\tbody_ranges\n"
        )
        for task in tasks:
            stream.write(manifest_line(task))


def deduplicate_assemblies(tasks, asm_by_name):
    """Keep the first task for each distinct assembly text."""
    unique_asm_by_name = {}
    representative_by_asm = {}
    for task in tasks:
        task_name = task["task_name"]
        asm = asm_by_name.get(task_name)
        if asm is None or asm in representative_by_asm:
            continue
        representative_by_asm[asm] = task_name
        unique_asm_by_name[task_name] = asm
    return unique_asm_by_name


def percentile(sorted_values, fraction: float) -> float:
    if not sorted_values:
        return math.nan
    position = fraction * (len(sorted_values) - 1)
    lower = math.floor(position)
    upper = math.ceil(position)
    if lower == upper:
        return float(sorted_values[lower])
    weight = position - lower
    return (
        sorted_values[lower] * (1.0 - weight)
        + sorted_values[upper] * weight
    )


def uniform_length_sample(tasks, count: int, low: int, high: int):
    """Choose unique tasks nearest to evenly spaced target ASM lengths."""
    if len(tasks) <= count:
        return sorted(tasks, key=lambda task: (task["asm_lines"], task["task_name"]))
    remaining = {
        task["task_name"]: task
        for task in tasks
    }
    targets = [
        low + index * (high - low) / (count - 1)
        for index in range(count)
    ] if count > 1 else [(low + high) / 2]
    selected = []
    for target in targets:
        choice = min(
            remaining.values(),
            key=lambda task: (
                abs(task["asm_lines"] - target),
                task["asm_lines"],
                task["task_name"],
            ),
        )
        selected.append(choice)
        del remaining[choice["task_name"]]
    return selected


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--binary-dir",
        type=Path,
        default=SCRIPT_DIR / ".binary",
    )
    parser.add_argument("--min-lines", type=int, default=1)
    parser.add_argument("--max-lines", type=int, default=100)
    parser.add_argument("--sample-count", type=int, default=200)
    parser.add_argument(
        "--sample-method",
        choices=("random", "uniform"),
        default="random",
        help="sampling method (default: random without replacement)",
    )
    parser.add_argument(
        "--seed",
        type=int,
        default=0,
        help="random seed for reproducible random sampling",
    )
    parser.add_argument(
        "--discover-jobs",
        type=int,
        default=min(4, os.cpu_count() or 1),
    )
    parser.add_argument(
        "--disasm-jobs",
        type=int,
        default=min(16, os.cpu_count() or 1),
    )
    args = parser.parse_args()
    if args.min_lines < 1 or args.max_lines < args.min_lines:
        parser.error("invalid line range")
    if args.sample_count < 1:
        parser.error("--sample-count must be positive")

    binary_dir = args.binary_dir.expanduser().resolve()
    binaries = sorted(
        path for path in binary_dir.iterdir()
        if path.is_file() and is_elf_executable(path)
    )
    if not binaries:
        raise RuntimeError(f"No ELF executables found under {binary_dir}")

    ghidra_root = REPO_ROOT / "thirdparty" / "ghidra_11.4.2_PUBLIC"
    print(
        f"Discovering functions in {len(binaries)} binaries "
        f"with {args.discover_jobs} workers ..."
    )
    discovered = {}
    failures = {}
    with ProcessPoolExecutor(max_workers=args.discover_jobs) as executor:
        futures = {
            executor.submit(discover_one, (binary, ghidra_root)): binary
            for binary in binaries
        }
        for index, future in enumerate(as_completed(futures), 1):
            binary = futures[future]
            try:
                binary_text, functions = future.result()
                discovered[binary_text] = functions
                print(
                    f"[discover {index}/{len(binaries)}] "
                    f"{binary.name}: {len(functions)} FUN_*"
                )
            except Exception as exc:
                failures[str(binary)] = repr(exc)
                print(f"[discover failed] {binary.name}: {exc!r}")
    if failures:
        failure_path = SCRIPT_DIR / "discovery_failures.tsv"
        with failure_path.open("w", encoding="utf-8") as stream:
            stream.write("binary\terror\n")
            for binary, error in sorted(failures.items()):
                stream.write(f"{binary}\t{error}\n")
        raise RuntimeError(
            f"Function discovery failed for {len(failures)} binaries; "
            f"see {failure_path}"
        )

    tasks = []
    for binary in binaries:
        binary_rel = binary.relative_to(SCRIPT_DIR).as_posix()
        binary_id = safe_binary_name(binary.name)
        for function in sorted(
            discovered[str(binary)],
            key=lambda item: (item["entry"], item["name"]),
        ):
            task_name = f"{binary_id}__{function['name']}"
            tasks.append(
                {
                    "task_name": task_name,
                    "binary_path": str(binary),
                    "binary_rel": binary_rel,
                    "binary_name": binary.name,
                    "function_name": function["name"],
                    "entry": function["entry"],
                    "ranges": function["ranges"],
                    "byte_size": sum(
                        end - start for start, end in function["ranges"]
                    ),
                    "ghidra_root": str(ghidra_root),
                }
            )
    if not tasks:
        raise RuntimeError("No FUN_xxx functions were discovered")
    if len({task["task_name"] for task in tasks}) != len(tasks):
        raise RuntimeError("Duplicate task names after binary qualification")

    write_manifest(SCRIPT_DIR / "all_functions.tsv", tasks)
    asm_dir = SCRIPT_DIR / ".asm_all"
    asm_dir.mkdir(parents=True, exist_ok=True)
    print(
        f"Disassembling {len(tasks)} FUN_* functions "
        f"with {args.disasm_jobs} workers ..."
    )
    asm_by_name = {}
    disasm_failures = {}
    with ProcessPoolExecutor(max_workers=args.disasm_jobs) as executor:
        task_iter = iter(tasks)
        pending = {}
        max_pending = max(args.disasm_jobs * 4, 1)

        def fill_pending():
            while len(pending) < max_pending:
                try:
                    task = next(task_iter)
                except StopIteration:
                    break
                pending[executor.submit(disassemble_one, task)] = task

        fill_pending()
        completed = 0
        while pending:
            done, _ = wait(
                pending,
                return_when=FIRST_COMPLETED,
            )
            for future in done:
                task = pending.pop(future)
                completed += 1
                try:
                    task_name, asm = future.result()
                    asm_by_name[task_name] = asm
                except Exception as exc:
                    disasm_failures[task["task_name"]] = repr(exc)
                if completed % 250 == 0 or completed == len(tasks):
                    print(f"[disasm {completed}/{len(tasks)}]")
            fill_pending()
    if disasm_failures:
        failure_path = SCRIPT_DIR / "disassembly_failures.tsv"
        with failure_path.open("w", encoding="utf-8") as stream:
            stream.write("task_name\terror\n")
            for task_name, error in sorted(disasm_failures.items()):
                stream.write(f"{task_name}\t{error}\n")
        print(
            f"Warning: {len(disasm_failures)} disassembly failures; "
            f"see {failure_path}"
        )

    successful_disassemblies = len(asm_by_name)
    asm_by_name = deduplicate_assemblies(tasks, asm_by_name)
    duplicate_count = successful_disassemblies - len(asm_by_name)
    for path in asm_dir.glob("*.s"):
        path.unlink()
    for task_name, asm in asm_by_name.items():
        (asm_dir / f"{task_name}.s").write_text(asm, encoding="utf-8")
    print(
        f"Kept {len(asm_by_name)} unique ASM files; "
        f"removed {duplicate_count} duplicates."
    )

    valid_tasks = []
    for task in tasks:
        asm = asm_by_name.get(task["task_name"])
        if asm is None:
            continue
        item = dict(task)
        line_cnt = 0
        for line in asm.splitlines():
            if line.startswith("CONSTANTS") or line.startswith("DATA"):
                break
            line_cnt += 1
        item["asm_lines"] = line_cnt
        valid_tasks.append(item)

    with (SCRIPT_DIR / "asm_stats.tsv").open(
        "w",
        encoding="utf-8",
    ) as stream:
        stream.write(
            "task_name\tbinary\tfunction_name\tentry\tbyte_size\tasm_lines\n"
        )
        for task in sorted(
            valid_tasks,
            key=lambda item: (item["asm_lines"], item["task_name"]),
        ):
            stream.write(
                f"{task['task_name']}\t{task['binary_rel']}\t"
                f"{task['function_name']}\t{task['entry']:#x}\t"
                f"{task['byte_size']}\t{task['asm_lines']}\n"
            )

    exact_counts = {}
    for task in valid_tasks:
        exact_counts[task["asm_lines"]] = (
            exact_counts.get(task["asm_lines"], 0) + 1
        )
    cumulative = 0
    with (SCRIPT_DIR / "line_distribution.tsv").open(
        "w",
        encoding="utf-8",
    ) as stream:
        stream.write("asm_lines\tfunction_count\tcumulative_count\n")
        for line_count in sorted(exact_counts):
            cumulative += exact_counts[line_count]
            stream.write(
                f"{line_count}\t{exact_counts[line_count]}\t{cumulative}\n"
            )

    eligible = [
        task for task in valid_tasks
        if args.min_lines <= task["asm_lines"] <= args.max_lines
    ]
    sample_count = min(args.sample_count, len(eligible))
    if args.sample_method == "uniform":
        selected = uniform_length_sample(
            eligible,
            sample_count,
            args.min_lines,
            args.max_lines,
        )
    else:
        selected = random.Random(args.seed).sample(eligible, sample_count)
    selected_names = {task["task_name"] for task in selected}
    for task in valid_tasks:
        task["selected"] = task["task_name"] in selected_names

    write_manifest(SCRIPT_DIR / "functions.tsv", selected)
    with (SCRIPT_DIR / "selected_functions.tsv").open(
        "w",
        encoding="utf-8",
    ) as stream:
        stream.write(
            "sample_index\ttarget_lines\ttask_name\tbinary\t"
            "function_name\tasm_lines\tbyte_size\n"
        )
        count = len(selected)
        for index, task in enumerate(selected):
            target = ""
            if args.sample_method == "uniform":
                target_lines = (
                    args.min_lines
                    if count == 1
                    else args.min_lines
                    + index
                    * (args.max_lines - args.min_lines)
                    / (count - 1)
                )
                target = f"{target_lines:.3f}"
            stream.write(
                f"{index + 1}\t{target}\t{task['task_name']}\t"
                f"{task['binary_rel']}\t{task['function_name']}\t"
                f"{task['asm_lines']}\t{task['byte_size']}\n"
            )

    lengths = sorted(task["asm_lines"] for task in valid_tasks)
    eligible_lengths = sorted(task["asm_lines"] for task in eligible)
    selected_lengths = sorted(task["asm_lines"] for task in selected)
    with (SCRIPT_DIR / "distribution_summary.txt").open(
        "w",
        encoding="utf-8",
    ) as stream:
        stream.write("ASM line-count definition: non-empty lines from ")
        stream.write("DisAssembler.apply(), including the func0 header.\n")
        stream.write(f"ELF binaries: {len(binaries)}\n")
        stream.write(f"FUN_* discovered: {len(tasks)}\n")
        stream.write(
            f"Successfully disassembled: {successful_disassemblies}\n"
        )
        stream.write(f"Unique ASM files: {len(valid_tasks)}\n")
        stream.write(f"Duplicate ASM files removed: {duplicate_count}\n")
        stream.write(
            f"Eligible [{args.min_lines}, {args.max_lines}]: "
            f"{len(eligible)}\n"
        )
        stream.write(
            f"Sample: {len(selected)} ({args.sample_method}, "
            f"without replacement)\n"
        )
        if args.sample_method == "random":
            stream.write(f"Random seed: {args.seed}\n")
        for label, values in (
            ("all", lengths),
            ("eligible", eligible_lengths),
            ("selected", selected_lengths),
        ):
            if not values:
                continue
            stream.write(
                f"{label}: min={values[0]} "
                f"p25={percentile(values, 0.25):.2f} "
                f"median={percentile(values, 0.5):.2f} "
                f"p75={percentile(values, 0.75):.2f} "
                f"p90={percentile(values, 0.9):.2f} "
                f"p95={percentile(values, 0.95):.2f} "
                f"p99={percentile(values, 0.99):.2f} "
                f"max={values[-1]}\n"
            )

    print((SCRIPT_DIR / "distribution_summary.txt").read_text())
    print(f"All ASM: {asm_dir}")
    print(f"Selected manifest: {SCRIPT_DIR / 'functions.tsv'}")


if __name__ == "__main__":
    main()
