"""Shared manifest, assembly, and pseudocode helpers for libssl."""

from __future__ import annotations

import glob
import os
import re
from pathlib import Path

from pdec.disassembler import DisAssembler


BENCH_DIR = Path(__file__).resolve().parent
REPO_ROOT = BENCH_DIR.parents[1]
GHIDRA_ROOT = REPO_ROOT / "thirdparty" / "ghidra_11.4.2_PUBLIC"
DEFAULT_BINARY = BENCH_DIR / ".binary" / "libssl.so.3"
DEFAULT_MANIFEST = BENCH_DIR / "functions.tsv"


def load_manifest(path: Path = DEFAULT_MANIFEST):
    tasks = []
    with Path(path).open(encoding="utf-8") as stream:
        for line_number, raw_line in enumerate(stream, 1):
            line = raw_line.rstrip("\n")
            if not line or line.startswith("#"):
                continue
            fields = line.split("\t")
            if len(fields) != 5:
                raise ValueError(
                    f"{path}:{line_number}: expected 5 tab-separated fields"
                )
            task_name, binary_rel, func_name, entry_text, ranges_text = fields
            ranges = []
            for item in ranges_text.split(","):
                start_text, end_text = item.split("-", 1)
                ranges.append((int(start_text, 0), int(end_text, 0)))
            tasks.append(
                {
                    "task_name": task_name,
                    "binary_path": str(
                        (BENCH_DIR / binary_rel).resolve()
                    ),
                    "func_name": func_name,
                    "entry": int(entry_text, 0),
                    "ranges": ranges,
                }
            )
    if not tasks:
        raise RuntimeError(f"No tasks found in {path}")
    return tasks


def normalize_asm(assembly: str) -> str:
    lines = (assembly or "").splitlines()
    if lines:
        lines[0] = "func0"
    return "\n".join(lines).rstrip("\n")


def disassemble_task(task) -> str:
    assembly = DisAssembler(
        data_info=True,
        func_name=task["func_name"],
        func_entry=task["entry"],
        func_ranges=task["ranges"],
        infer_bound=True,
        ghidra_root=str(GHIDRA_ROOT),
    ).apply(task["binary_path"])
    return normalize_asm(assembly)


def prediction_paths(directory: Path, task_name: str):
    directory = Path(directory)
    primary = directory / f"{task_name}.c"
    paths = [primary] if primary.is_file() else []
    paths.extend(
        Path(path)
        for path in sorted(
            glob.glob(str(directory / f"{task_name}.hyp*.c"))
        )
    )
    return paths


def normalize_pseudocode(pseudocode: str, function_name: str) -> str:
    return re.sub(
        rf"\b{re.escape(function_name)}\b",
        "func0",
        pseudocode,
    )


def prepare_pseudocode(tasks, prior_dir: Path, force: bool = False):
    prior_dir = Path(prior_dir)
    prior_dir.mkdir(parents=True, exist_ok=True)
    pending = [
        task
        for task in tasks
        if force or not (prior_dir / f"{task['task_name']}.c").is_file()
    ]
    if not pending:
        return 0, 0

    binaries = {task["binary_path"] for task in pending}
    if len(binaries) != 1:
        raise ValueError(
            "Batch pseudocode extraction requires one shared ELF image"
        )
    requests = [
        {
            "task_name": task["task_name"],
            "name": task["func_name"],
            "entry": task["entry"],
        }
        for task in pending
    ]
    outputs = DisAssembler(
        ghidra_root=str(GHIDRA_ROOT),
    ).decompile_functions(
        str(next(iter(binaries))),
        requests,
    )

    saved = 0
    for task in pending:
        pseudocode = outputs.get(task["task_name"])
        if not pseudocode:
            continue
        pseudocode = normalize_pseudocode(
            pseudocode,
            task["func_name"],
        )
        (prior_dir / f"{task['task_name']}.c").write_text(
            pseudocode,
            encoding="utf-8",
        )
        saved += 1
    return saved, len(pending) - saved


def resolve_prediction_dir(model: str, explicit: str | None = None):
    if explicit:
        return Path(explicit).expanduser().resolve()
    if model == "pdec":
        return BENCH_DIR / ".decompile"
    return BENCH_DIR / f".decompile_{model}"
