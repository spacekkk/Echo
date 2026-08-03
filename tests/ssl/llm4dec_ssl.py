#!/usr/bin/env python3
"""Run LLM4Decompile v2 on Ghidra pseudocode from stripped libssl."""

from __future__ import annotations

import argparse
import os
import shutil
import sys
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]
PYTHON_ROOT = REPO_ROOT / "python"
BENCH_DIR = REPO_ROOT / "benchmarks" / "libssl"
TESTS_MAIN = REPO_ROOT / "tests" / "main"
for path in (PYTHON_ROOT, BENCH_DIR, TESTS_MAIN):
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))

from pdec.configs import Config  # noqa: E402
from pdec.decompiler import Decompiler  # noqa: E402

import pdec_single  # noqa: E402
from common import prepare_pseudocode  # noqa: E402


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--model",
        default="llm4dec-6.7b-v2",
        choices=("llm4dec-1.3b-v2", "llm4dec-6.7b-v2"),
    )
    parser.add_argument(
        "--server",
        default=os.environ.get("LLM4DEC_SERVER", "http://localhost:8000"),
    )
    parser.add_argument("--repeat", type=int, default=1)
    parser.add_argument("--rounds", type=int, default=1)
    parser.add_argument("--jobs", type=int, default=16)
    parser.add_argument("--n-gpus", type=int, default=8)
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("--prepare-only", action="store_true")
    parser.add_argument("--force-pseudocode", action="store_true")
    args = parser.parse_args()

    tasks = pdec_single.load_function_manifest(str(BENCH_DIR))
    if args.limit:
        tasks = tasks[: args.limit]

    model_dir = REPO_ROOT / "models" / args.model
    if not args.prepare_only and not model_dir.is_dir():
        raise FileNotFoundError(
            f"Missing LLM4Decompile v2 tokenizer/model directory: "
            f"{model_dir}\n"
            "Use --prepare-only now, then install the v2 model before "
            "running inference."
        )

    prior_dir = BENCH_DIR / ".prior"
    saved, failed = prepare_pseudocode(
        tasks,
        prior_dir,
        force=args.force_pseudocode,
    )
    print(f"[pseudocode] generated={saved} failed={failed}")
    if args.prepare_only:
        return

    missing_priors = [
        task["task_name"]
        for task in tasks
        if not (prior_dir / f"{task['task_name']}.c").is_file()
    ]
    if missing_priors:
        raise RuntimeError(
            f"Missing pseudocode for {len(missing_priors)} functions"
        )

    prompts = []
    for task in tasks:
        prior = (prior_dir / f"{task['task_name']}.c").read_text(
            encoding="utf-8"
        )
        prompts.append(
            "# This is the assembly code:\n"
            + prior.strip()
            + "\n# What is the source code?\n"
        )

    print("Disassembling target functions ...")
    asms = pdec_single.parallel_disassemble_manifest(
        tasks,
        num_workers=args.jobs,
    )
    valid = [
        (task, asm, prompt)
        for task, asm, prompt in zip(tasks, asms, prompts)
        if asm is not None
    ]
    if not valid:
        raise RuntimeError("No valid target assemblies")
    task_names = [task["task_name"] for task, _, _ in valid]
    target_asms = [asm for _, asm, _ in valid]
    valid_prompts = [prompt for _, _, prompt in valid]

    config = Config(compiler="gcc-12", flags=["-O3"])
    decompiler = Decompiler(
        server=args.server,
        model_name=args.model,
        n_gpus=args.n_gpus,
        save_dir=str(SCRIPT_DIR / ".tmp_llm4dec_ssl"),
    )
    decompiler.set_tasks(task_names, target_asms, config=config)
    decompiler.apply_external(
        task_names * args.repeat,
        valid_prompts * args.repeat,
        config,
        n_repeats=args.repeat,
        rounds=args.rounds,
        temperature=0.0,
    )

    records_dir = SCRIPT_DIR / "records"
    records_dir.mkdir(parents=True, exist_ok=True)
    record_path = (
        records_dir
        / f".libssl_{args.model}_{args.repeat}_{args.rounds}.json"
    )
    decompiler.export_records_json(str(record_path))

    output_dir = BENCH_DIR / ".decompile_llm4dec-v2"
    if output_dir.exists():
        shutil.rmtree(output_dir)
    decompiler.dump_best_to_decompile(str(output_dir))
    print(f"Predictions saved to {output_dir}")
    print(
        "Evaluate with: cd benchmarks/libssl && "
        "python eval.py --model llm4dec-v2"
    )


if __name__ == "__main__":
    main()
