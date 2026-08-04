#!/usr/bin/env python3

import os
import json
import math
import argparse
import subprocess
import tempfile
from pathlib import Path

from pdec.utils import token_level_similarity
from pdec.normalize import normalize_c_code


def get_bool_env(name, default=False):
    value = os.environ.get(name)

    if value is None:
        return default

    return value.strip().lower() in (
        "1",
        "true",
        "yes",
        "y",
        "on",
    )


need_header = get_bool_env(
    "NEED_HEADER",
    default=False,
)
need_header = True

psychec_gen_path = "../../../psychec/psychecgen"
psychec_solver_path = "../../../psychec/psychecsolver-exe"

def infer_header(c_path: str) -> str:
    c_file = Path(c_path)

    if c_file.suffix != ".c":
        raise ValueError(f"Expected a .c file, got: {c_path}")

    header_path = c_file.with_suffix(".h")
    cstr_path = c_file.with_suffix(".cstr")

    gen_result = subprocess.run(
        [
            psychec_gen_path,
            str(c_file),
            "-o",
            str(cstr_path),
        ],
        timeout=3,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )

    if gen_result.returncode != 0:
        raise RuntimeError(
            f"psychecgen failed with code {gen_result.returncode}\n"
            f"stdout:\n{gen_result.stdout}\n"
            f"stderr:\n{gen_result.stderr}"
        )

    solver_result = subprocess.run(
        [
            psychec_solver_path,
            "-i",
            str(cstr_path),
            "-o",
            str(header_path),
        ],
        timeout=3,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )

    if solver_result.returncode != 0:
        raise RuntimeError(
            f"psychecsolver failed with code "
            f"{solver_result.returncode}\n"
            f"stdout:\n{solver_result.stdout}\n"
            f"stderr:\n{solver_result.stderr}"
        )

    if not header_path.is_file():
        raise RuntimeError(
            f"Header was not generated: {header_path}"
        )

    return header_path.read_text(encoding="utf-8")

def add_inferred_header(code: str) -> str:
    """
    Write code to a temporary .c file, infer its header,
    and prepend the inferred header to the code.
    """
    with tempfile.TemporaryDirectory(
        prefix="source_similarity_"
    ) as tmpdir:
        pred_path = os.path.join(
            tmpdir,
            "prediction.c",
        )

        with open(
            pred_path,
            "w",
            encoding="utf-8",
        ) as f:
            f.write(code)

        header = infer_header(pred_path)

    if header.strip():
        return header.rstrip() + "\n" + code

    return code


def load_ground_truth(
    benchmarks_root: str,
    bench_name: str,
    task_name: str,
):
    c_path = os.path.join(
        benchmarks_root,
        bench_name,
        ".c",
        f"{task_name}.c",
    )

    if not os.path.isfile(c_path):
        raise FileNotFoundError(
            f"Ground-truth C file not found: {c_path}"
        )

    with open(
        c_path,
        "r",
        encoding="utf-8",
    ) as f:
        return f.read()


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-b",
        "--bench",
        required=True,
        help="Benchmark name.",
    )

    parser.add_argument(
        "-i",
        "--input",
        required=True,
        help="Input JSON record file.",
    )

    parser.add_argument(
        "--benchmarks-root",
        default="../../benchmarks",
    )

    parser.add_argument(
        "--topk",
        type=int,
        default=None,
        help="Only consider the first K predictions per task.",
    )

    args = parser.parse_args()

    if args.topk is not None and args.topk <= 0:
        raise ValueError(
            f"--topk must be positive, got {args.topk}"
        )

    with open(
        args.input,
        "r",
        encoding="utf-8",
    ) as f:
        records = json.load(f)

    scores = []
    skipped = 0

    for task_name, record in records.items():
        preds = record.get("preds", [])
        dists = record.get("dists", [])

        if not isinstance(preds, list):
            skipped += 1
            continue

        if not isinstance(dists, list):
            skipped += 1
            continue

        pair_count = min(
            len(preds),
            len(dists),
        )

        if args.topk is not None:
            pair_count = min(
                pair_count,
                args.topk,
            )

        valid_indices = [
            index
            for index in range(pair_count)
            if isinstance(preds[index], str)
            and isinstance(dists[index], (int, float))
            and math.isfinite(dists[index])
        ]

        if not valid_indices:
            skipped += 1
            continue

        best_index = min(
            valid_indices,
            key=lambda index: dists[index],
        )

        try:
            ground_truth = load_ground_truth(
                benchmarks_root=args.benchmarks_root,
                bench_name=args.bench,
                task_name=task_name,
            )

            code = preds[best_index]

            if need_header:
                code = add_inferred_header(code)

            code = normalize_c_code(code)

            score = token_level_similarity(
                ground_truth,
                code,
            )

        except Exception as exc:
            print(
                f"[WARN] Failed to process {task_name}: "
                f"{exc!r}"
            )
            skipped += 1
            continue

        if not isinstance(score, (int, float)):
            skipped += 1
            continue

        if not math.isfinite(score):
            skipped += 1
            continue

        scores.append(float(score))

    if not scores:
        raise RuntimeError(
            "No valid similarity scores were collected."
        )

    average_score = sum(scores) / len(scores)

    print(
        f"Average token-level similarity: "
        f"{average_score:.6f}"
    )
    print(
        f"Evaluated tasks: "
        f"{len(scores)}/{len(records)}"
    )
    print(
        f"Skipped tasks: {skipped}"
    )


if __name__ == "__main__":
    main()