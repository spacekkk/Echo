#!/usr/bin/env python3
"""Parallel per-prediction correctness evaluation and distance analysis."""

import argparse
import csv
import importlib.util
import json
import math
import os
import shutil
import sys
import tempfile
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]
sys.path.insert(0, str(REPO_ROOT / "python"))
os.environ.setdefault("DEFAULT_CC", "gcc-12")
os.environ.setdefault("DEFAULT_CC_FLAG", "-O2")
DEFAULT_RECORDS = {
    benchmark: SCRIPT_DIR / "records" / (
        f"{benchmark}_echo-1.3b_pipeline_10_10_0.phase_3.json"
    )
    for benchmark in ("exebench", "human_eval", "synthesis")
}
RAW_FIELDS = [
    "benchmark", "task", "pred_index", "record_dist", "eval_dist",
    "correct", "match", "functional", "status", "config",
]

_EVAL_MODULE = None
_BENCHMARK = None
_BENCHMARK_DIR = None
_BENCHMARK_DATA = None


def _load_module(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(f"Cannot load evaluator: {path}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def _init_worker(benchmark, benchmark_dir):
    global _EVAL_MODULE, _BENCHMARK, _BENCHMARK_DIR, _BENCHMARK_DATA
    _BENCHMARK = benchmark
    _BENCHMARK_DIR = Path(benchmark_dir)
    sys.path.insert(0, str(_BENCHMARK_DIR))
    _EVAL_MODULE = _load_module(
        _BENCHMARK_DIR / "eval.py",
        f"echo_relation_eval_{benchmark}",
    )
    with (_BENCHMARK_DIR / "data.json").open(encoding="utf-8") as stream:
        data = json.load(stream)
    if isinstance(data, list):
        _BENCHMARK_DATA = {row["task_name"]: row for row in data}
    else:
        _BENCHMARK_DATA = data


def _link_if_present(source, destination):
    if source.exists():
        destination.symlink_to(source, target_is_directory=source.is_dir())


def _evaluate_candidate(job):
    task, pred_index, pred, record_dist, config = job
    base = {
        "benchmark": _BENCHMARK,
        "task": task,
        "pred_index": pred_index,
        "record_dist": record_dist,
        "eval_dist": None,
        "correct": 0,
        "match": 0,
        "functional": 0,
        "status": "evaluation_error",
        "config": config or "",
    }
    if pred is None:
        base["status"] = "missing_prediction"
        return base

    configured_pred = pred
    if config and "// Config:" not in pred:
        configured_pred = f"{config}\n// <|end_of_config|>\n{pred}"

    previous_cwd = os.getcwd()
    try:
        with tempfile.TemporaryDirectory(prefix="echo-correctness-") as temp:
            sandbox = Path(temp)
            for name in (".binary", ".source", ".c", "clib", "nlohmann"):
                _link_if_present(_BENCHMARK_DIR / name, sandbox / name)
            (sandbox / ".eval").mkdir()
            predictions = sandbox / "predictions"
            predictions.mkdir()
            (predictions / f"{task}.c").write_text(
                configured_pred,
                encoding="utf-8",
            )
            os.chdir(sandbox)

            entry = dict(_BENCHMARK_DATA[task])
            if _BENCHMARK == "human_eval":
                entry["_decompile_dir"] = str(predictions)
                entry["_is_forklift"] = False
                result = _EVAL_MODULE.worker(entry)
                if result is None:
                    base["status"] = "compile_error"
                    return base
                _, eval_dist, match, functional = result
                status = "ok"
            elif _BENCHMARK == "exebench":
                entry["_decompile_dir"] = str(predictions)
                entry["_is_forklift"] = False
                entry["_needs_header"] = False
                entry["_include_real_deps_for_c"] = False
                entry["_io_limit"] = None
                result = _EVAL_MODULE.worker(entry)
                if result is None:
                    base["status"] = "compile_error"
                    return base
                _, eval_dist, functional, match = result
                status = "ok"
            else:
                result = _EVAL_MODULE._eval_one(
                    (task, entry, str(predictions), False)
                )
                status = result["status"]
                eval_dist = result["dist"]
                match = result["match"]
                functional = result["valid"]

            base.update({
                "eval_dist": eval_dist,
                "match": int(bool(match)),
                "functional": int(bool(functional)),
                "correct": int(bool(match) or bool(functional)),
                "status": status,
            })
            return base
    except Exception as exc:
        base["status"] = f"evaluation_error:{type(exc).__name__}"
        return base
    finally:
        os.chdir(previous_cwd)


def _jobs_from_record(record_path):
    with record_path.open(encoding="utf-8") as stream:
        payload = json.load(stream)
    jobs = []
    for task, info in payload.items():
        if task == "__metrics__":
            continue
        preds = info.get("preds", [])
        dists = info.get("dists", [])
        configs = info.get("configs", [])
        if len(preds) != len(dists):
            raise ValueError(
                f"{record_path}: {task} has {len(preds)} preds but "
                f"{len(dists)} dists"
            )
        for index, (pred, dist) in enumerate(zip(preds, dists)):
            config = configs[index] if index < len(configs) else info.get("config")
            jobs.append((task, index, pred, dist, config))
    return jobs


def _write_analysis(raw_csv, analysis_csv, bins):
    with raw_csv.open(newline="", encoding="utf-8") as stream:
        rows = list(csv.DictReader(stream))
    usable = [
        row for row in rows
        if row["record_dist"] not in ("", "None")
    ]
    values = [float(row["record_dist"]) for row in usable]
    correct = [int(row["correct"]) for row in usable]
    mean_x = sum(values) / len(values) if values else float("nan")
    mean_y = sum(correct) / len(correct) if correct else float("nan")
    covariance = sum(
        (x - mean_x) * (y - mean_y) for x, y in zip(values, correct)
    )
    variance_x = sum((x - mean_x) ** 2 for x in values)
    variance_y = sum((y - mean_y) ** 2 for y in correct)
    correlation = (
        covariance / math.sqrt(variance_x * variance_y)
        if variance_x > 0 and variance_y > 0 else float("nan")
    )

    with analysis_csv.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=[
            "benchmark", "dist_min", "dist_max", "predictions",
            "correct_predictions", "correctness_rate",
            "pearson_dist_correct",
        ])
        writer.writeheader()
        for benchmark in ("all", "exebench", "human_eval", "synthesis"):
            selected = usable if benchmark == "all" else [
                row for row in usable if row["benchmark"] == benchmark
            ]
            for bin_index in range(bins):
                lower = bin_index / bins
                upper = (bin_index + 1) / bins
                members = [
                    row for row in selected
                    if lower <= float(row["record_dist"])
                    and (float(row["record_dist"]) < upper or bin_index == bins - 1)
                ]
                n_correct = sum(int(row["correct"]) for row in members)
                writer.writerow({
                    "benchmark": benchmark,
                    "dist_min": lower,
                    "dist_max": upper,
                    "predictions": len(members),
                    "correct_predictions": n_correct,
                    "correctness_rate": n_correct / len(members) if members else "",
                    "pearson_dist_correct": correlation if benchmark == "all" else "",
                })
    print(f"Saved relationship analysis: {analysis_csv}")
    print(f"Overall Pearson(record_dist, correct): {correlation:.6f}")


def parse_args():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=SCRIPT_DIR / "csv" / "correctness_vs_dist.csv")
    parser.add_argument("--analysis-output", type=Path, default=SCRIPT_DIR / "csv" / "correctness_vs_dist_bins.csv")
    parser.add_argument("-j", "--jobs", type=int, default=min(32, os.cpu_count() or 1))
    parser.add_argument("--bins", type=int, default=10)
    parser.add_argument("--limit", type=int, default=0, help="Evaluate at most this many predictions per benchmark (0 means all).")
    parser.add_argument("--benchmarks", nargs="+", choices=tuple(DEFAULT_RECORDS), default=list(DEFAULT_RECORDS))
    return parser.parse_args()


def main():
    args = parse_args()
    if args.jobs < 1 or args.bins < 1 or args.limit < 0:
        raise SystemExit("--jobs/--bins must be positive and --limit non-negative")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    total_written = 0
    with args.output.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=RAW_FIELDS)
        writer.writeheader()
        for benchmark in args.benchmarks:
            record = DEFAULT_RECORDS[benchmark]
            if not record.is_file():
                raise FileNotFoundError(record)
            jobs = _jobs_from_record(record)
            if args.limit:
                jobs = jobs[:args.limit]
            benchmark_dir = REPO_ROOT / "benchmarks" / benchmark
            print(f"Evaluating {benchmark}: {len(jobs)} predictions with {args.jobs} workers")
            with ProcessPoolExecutor(
                max_workers=args.jobs,
                initializer=_init_worker,
                initargs=(benchmark, str(benchmark_dir)),
            ) as executor:
                futures = [executor.submit(_evaluate_candidate, job) for job in jobs]
                for completed, future in enumerate(as_completed(futures), 1):
                    writer.writerow(future.result())
                    total_written += 1
                    if completed % 100 == 0 or completed == len(jobs):
                        stream.flush()
                        print(f"[{benchmark}] {completed}/{len(jobs)}", flush=True)
    print(f"Saved {total_written} per-prediction evaluations: {args.output}")
    _write_analysis(args.output, args.analysis_output, args.bins)


if __name__ == "__main__":
    main()
