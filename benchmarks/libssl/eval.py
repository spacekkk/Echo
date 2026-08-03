#!/usr/bin/env python3
"""Parallel exact-assembly evaluation for libssl predictions."""

from __future__ import annotations

import argparse
import json
import os
import shlex
import sys
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path


BENCH_DIR = Path(__file__).resolve().parent
REPO_ROOT = BENCH_DIR.parents[1]
PYTHON_ROOT = REPO_ROOT / "python"
if str(PYTHON_ROOT) not in sys.path:
    sys.path.insert(0, str(PYTHON_ROOT))

from pdec.compiler import Compiler  # noqa: E402
from pdec.configs import Config  # noqa: E402

from common import (  # noqa: E402
    disassemble_task,
    load_manifest,
    prediction_paths,
    resolve_prediction_dir,
)


def evaluate_task(payload):
    task, prediction_dir, compiler, flags = payload
    task_name = task["task_name"]
    paths = prediction_paths(Path(prediction_dir), task_name)
    if not paths:
        return {
            "task_name": task_name,
            "status": "missing",
            "match": False,
        }

    try:
        target_asm = disassemble_task(task)
    except Exception as exc:
        return {
            "task_name": task_name,
            "status": "target_error",
            "match": False,
            "error": repr(exc),
        }

    config = Config(compiler=compiler, flags=flags)
    cc = Compiler()
    compiled = 0
    errors = []
    for path in paths:
        try:
            code = path.read_text(encoding="utf-8")
            recompiled_asm = cc.apply(code, config)
        except Exception as exc:
            errors.append(f"{path.name}: {exc!r}")
            continue
        if recompiled_asm is None:
            errors.append(f"{path.name}: compilation failed")
            continue
        target_asm = target_asm.rstrip("\n")
        recompiled_asm = recompiled_asm.rstrip("\n")
        compiled += 1
        if target_asm == recompiled_asm:
            return {
                "task_name": task_name,
                "status": "match",
                "match": True,
                "compiled_hypotheses": compiled,
                "matched_path": path.name,
            }

    return {
        "task_name": task_name,
        "status": "mismatch" if compiled else "compile_failed",
        "match": False,
        "compiled_hypotheses": compiled,
        "errors": errors,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-m",
        "--model",
        default="pdec",
        help=(
            "pdec reads .decompile; other names read "
            ".decompile_<model>"
        ),
    )
    parser.add_argument("--predictions")
    parser.add_argument("-j", "--jobs", type=int, default=min(16, os.cpu_count() or 1))
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument(
        "--compiler",
        default=os.environ.get("DEFAULT_CC", "gcc-12"),
    )
    parser.add_argument(
        "--flags",
        default=os.environ.get("DEFAULT_CC_FLAG", "-O3"),
        help="Shell-style compiler flag string (default: -O3).",
    )
    parser.add_argument(
        "--output",
        type=Path,
        help="Optional JSON file for per-function results.",
    )
    args = parser.parse_args()

    tasks = load_manifest()
    if args.limit:
        tasks = tasks[: args.limit]
    prediction_dir = resolve_prediction_dir(args.model, args.predictions)
    compiler_flags = shlex.split(args.flags)
    payloads = [
        (task, str(prediction_dir), args.compiler, compiler_flags)
        for task in tasks
    ]

    results = []
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        futures = [
            executor.submit(evaluate_task, payload)
            for payload in payloads
        ]
        for index, future in enumerate(as_completed(futures), 1):
            result = future.result()
            results.append(result)
            print(
                f"[{index}/{len(tasks)}] "
                f"{result['task_name']} {result['status']}",
                flush=True,
            )

    results.sort(key=lambda item: item["task_name"])
    counts = {}
    for result in results:
        counts[result["status"]] = counts.get(result["status"], 0) + 1
    matched = counts.get("match", 0)
    compiled = matched + counts.get("mismatch", 0)

    print(f"\n[libssl/{args.model}]")
    print(f"prediction dir       : {prediction_dir}")
    print(f"total manifest tasks : {len(tasks)}")
    print(f"compiled tasks       : {compiled}")
    print(f"exact matches        : {matched}")
    print(f"exact match rate     : {matched / len(tasks):.6f}")
    print(
        "compiled-only rate  : "
        f"{matched / compiled:.6f}" if compiled else
        "compiled-only rate  : nan"
    )
    print(f"status counts        : {json.dumps(counts, sort_keys=True)}")

    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(
            json.dumps(
                {
                    "model": args.model,
                    "prediction_dir": str(prediction_dir),
                    "compiler": args.compiler,
                    "flags": compiler_flags,
                    "total": len(tasks),
                    "matched": matched,
                    "exact_match_rate": matched / len(tasks),
                    "counts": counts,
                    "results": results,
                },
                indent=2,
            ),
            encoding="utf-8",
        )


if __name__ == "__main__":
    main()
