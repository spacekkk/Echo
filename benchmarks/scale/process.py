#!/usr/bin/env python3

import os
import re
import json
import shutil
import subprocess
import tempfile
import argparse
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor

from datasets import load_dataset

from pdec.utils import format_c_code


RENAME_KEYS = [
    "func_def",
    "func_head",
    "func_head_types",
    "synth_deps",
    "real_deps",
    "synth_exe_wrapper",
    "real_exe_wrapper",
]

DATASET_NAME = "exebench"
DATASET_SPLITS = [
    "valid_real",
    "test_real",
  # "valid_synth",
  # "test_synth",
]

OUTPUT_CODE_DIR = ".code"
OUTPUT_JSON = "data.json"

MIN_LINES = 1
MAX_LINES = 101
BIN_WIDTH = 25
SAMPLES_PER_BIN = 40

NUM_BINS = (MAX_LINES - MIN_LINES + 1) // BIN_WIDTH
TARGET_SAMPLES = NUM_BINS * SAMPLES_PER_BIN


def rename_func_in_text(text, old_name, new_name="func0"):
    if not isinstance(text, str):
        return text

    return re.sub(
        rf"\b{re.escape(old_name)}\s*\(",
        f"{new_name}(",
        text,
    )


def finalize_row(row):
    row = dict(row)
    old_name = row.get("fname")

    if old_name:
        for key in RENAME_KEYS:
            value = row.get(key)

            if value is not None:
                row[key] = rename_func_in_text(
                    value,
                    old_name,
                    "func0",
                )

    row.pop("asm", None)
    row["fname"] = "func0"

    return row


def build_code(row):
    synth_deps = row.get("synth_deps") or ""
    func_def = row.get("func_def") or ""

    if synth_deps and not synth_deps.endswith("\n"):
        synth_deps += "\n"

    return synth_deps + func_def


def count_code_lines(code):
    formatted_code = format_c_code(code)
    return len(formatted_code.splitlines())


def get_bin_index(num_lines):
    """
    1-50    -> 0
    51-100  -> 1
    ...
    451-500 -> 9
    """
    if num_lines < MIN_LINES or num_lines > MAX_LINES:
        return None

    return (num_lines - MIN_LINES) // BIN_WIDTH


def get_bin_range(bin_index):
    lower = MIN_LINES + bin_index * BIN_WIDTH
    upper = min(lower + BIN_WIDTH - 1, MAX_LINES)
    return lower, upper


def all_bins_full(bin_counts):
    return all(
        bin_counts[index] >= SAMPLES_PER_BIN
        for index in range(NUM_BINS)
    )


def gcc_compile(code, gcc="gcc", cflags=None):
    if cflags is None:
        cflags = ["-O3"]

    with tempfile.TemporaryDirectory(
        prefix="exebench_compile_"
    ) as tmpdir:
        c_path = os.path.join(tmpdir, "test.c")
        o_path = os.path.join(tmpdir, "test.o")

        try:
            with open(c_path, "w", encoding="utf-8") as f:
                f.write(code)

            cmd = [
                gcc,
                *cflags,
                "-c",
                c_path,
                "-o",
                o_path,
            ]

            result = subprocess.run(
                cmd,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
                text=True,
            )

            return result.returncode == 0, result.stderr

        except Exception as exc:
            return False, repr(exc)


def process_one_row(item):
    """
    Worker process entry.

    Input:
        {
            "split": ...,
            "split_index": ...,
            "row": ...
        }

    Output:
        {
            "status": "valid" | "out_of_range" | "empty" |
                      "format_error" | "compile_error",
            ...
        }
    """
    split = item["split"]
    split_index = item["split_index"]

    try:
        row = finalize_row(item["row"])
        code = build_code(row)
    except Exception as exc:
        return {
            "status": "format_error",
            "split": split,
            "split_index": split_index,
            "error": repr(exc),
        }

    if not code.strip():
        return {
            "status": "empty",
            "split": split,
            "split_index": split_index,
        }

    try:
        num_lines = count_code_lines(code)
    except Exception as exc:
        return {
            "status": "format_error",
            "split": split,
            "split_index": split_index,
            "error": repr(exc),
        }

    bin_index = get_bin_index(num_lines)

    if bin_index is None:
        return {
            "status": "out_of_range",
            "split": split,
            "split_index": split_index,
            "num_lines": num_lines,
        }

    valid, error = gcc_compile(
        code,
        gcc="gcc",
        cflags=["-O3"],
    )

    if not valid:
        return {
            "status": "compile_error",
            "split": split,
            "split_index": split_index,
            "num_lines": num_lines,
            "bin_index": bin_index,
            "error": error,
        }

    return {
        "status": "valid",
        "split": split,
        "split_index": split_index,
        "num_lines": num_lines,
        "bin_index": bin_index,
        "row": row,
        "code": code,
    }


def reset_output_directory():
    if os.path.exists(OUTPUT_CODE_DIR):
        shutil.rmtree(OUTPUT_CODE_DIR)

    os.makedirs(OUTPUT_CODE_DIR, exist_ok=True)


def save_outputs(selected_rows):
    json_rows = []

    for row in selected_rows:
        code = row["code"]
        task_name = row["task_name"]

        code_path = os.path.join(
            OUTPUT_CODE_DIR,
            f"{task_name}.c",
        )

        with open(code_path, "w", encoding="utf-8") as f:
            f.write(code)

        output_row = dict(row)
        output_row.pop("code", None)
        json_rows.append(output_row)

    with open(OUTPUT_JSON, "w", encoding="utf-8") as f:
        json.dump(
            json_rows,
            f,
            indent=2,
            ensure_ascii=False,
        )


def print_summary(bin_counts, all_bin_counts):
    print()
    print("=" * 72)
    print("Selection summary")
    print("=" * 72)

    total = 0

    for bin_index in range(NUM_BINS):
        lower, upper = get_bin_range(bin_index)
        selected = bin_counts[bin_index]
        available = all_bin_counts[bin_index]
        total += selected

        print(
            f"{lower:4d}-{upper:4d} lines: "
            f"selected={selected:2d}/{SAMPLES_PER_BIN}, "
            f"valid_seen={available}"
        )

    print("-" * 72)
    print(f"Total selected: {total}/{TARGET_SAMPLES}")


def process_result(
    result,
    selected_rows,
    bin_counts,
    all_bin_counts,
    stats,
):
    status = result["status"]

    if status == "empty":
        stats["empty"] += 1
        return

    if status == "out_of_range":
        stats["out_of_range"] += 1
        return

    if status == "format_error":
        stats["format_errors"] += 1
        print(
            f"[FORMAT FAIL] split={result['split']}, "
            f"index={result['split_index']}: "
            f"{result.get('error', '')[:1000]}"
        )
        return

    if status == "compile_error":
        stats["compile_failures"] += 1

        bin_index = result["bin_index"]
        lower, upper = get_bin_range(bin_index)

        print(
            f"[COMPILE FAIL] split={result['split']}, "
            f"index={result['split_index']}, "
            f"lines={result['num_lines']}, "
            f"bin={lower}-{upper}"
        )

        error = result.get("error")
        if error:
            print(error[:1000])

        return

    if status != "valid":
        stats["unknown"] += 1
        return

    stats["valid_in_range"] += 1

    bin_index = result["bin_index"]
    all_bin_counts[bin_index] += 1

    if bin_counts[bin_index] >= SAMPLES_PER_BIN:
        stats["skipped_full_bins"] += 1
        return

    lower, upper = get_bin_range(bin_index)
    task_name = f"task_{len(selected_rows)}"

    row = result["row"]
    row["task_name"] = task_name
    row["num_lines"] = result["num_lines"]
    row["length_group"] = f"{lower}-{upper}"
    row["dataset_split"] = result["split"]
    row["dataset_index"] = result["split_index"]
    row["code"] = result["code"]

    selected_rows.append(row)
    bin_counts[bin_index] += 1

    print(
        f"[SAVE] {task_name}: "
        f"split={result['split']}, "
        f"index={result['split_index']}, "
        f"lines={result['num_lines']}, "
        f"bin={lower}-{upper}, "
        f"bin_count={bin_counts[bin_index]}/"
        f"{SAMPLES_PER_BIN}, "
        f"total={len(selected_rows)}/{TARGET_SAMPLES}"
    )


def iter_batches(dataset, split, batch_size):
    batch = []

    for split_index, raw_row in enumerate(dataset):
        batch.append({
            "split": split,
            "split_index": split_index,
            "row": dict(raw_row),
        })

        if len(batch) >= batch_size:
            yield batch
            batch = []

    if batch:
        yield batch


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=os.cpu_count(),
        help="Number of worker processes.",
    )

    parser.add_argument(
        "--batch-size",
        type=int,
        default=256,
        help="Number of dataset rows processed per batch.",
    )

    args = parser.parse_args()

    if args.jobs is None or args.jobs <= 0:
        raise ValueError(
            f"--jobs must be positive, got {args.jobs}"
        )

    if args.batch_size <= 0:
        raise ValueError(
            f"--batch-size must be positive, got {args.batch_size}"
        )

    print(f"Workers    : {args.jobs}")
    print(f"Batch size : {args.batch_size}")

    reset_output_directory()

    selected_rows = []
    bin_counts = defaultdict(int)
    all_bin_counts = defaultdict(int)

    stats = defaultdict(int)

    with ProcessPoolExecutor(
        max_workers=args.jobs
    ) as executor:
        for split in DATASET_SPLITS:
            if all_bins_full(bin_counts):
                break

            print(f"Loading split: {split}")

            dataset = load_dataset(
                DATASET_NAME,
                split=split,
            )

            for batch_index, batch in enumerate(
                iter_batches(
                    dataset,
                    split,
                    args.batch_size,
                )
            ):
                if all_bins_full(bin_counts):
                    break

                stats["scanned"] += len(batch)

                results = executor.map(
                    process_one_row,
                    batch,
                    chunksize=1,
                )

                for result in results:
                    process_result(
                        result=result,
                        selected_rows=selected_rows,
                        bin_counts=bin_counts,
                        all_bin_counts=all_bin_counts,
                        stats=stats,
                    )

                print(
                    f"[BATCH] split={split}, "
                    f"batch={batch_index}, "
                    f"scanned={stats['scanned']}, "
                    f"selected={len(selected_rows)}/"
                    f"{TARGET_SAMPLES}"
                )

    save_outputs(selected_rows)
    print_summary(bin_counts, all_bin_counts)

    print()
    print(f"Samples submitted        : {stats['scanned']}")
    print(f"Valid samples in range   : {stats['valid_in_range']}")
    print(f"Out-of-range samples     : {stats['out_of_range']}")
    print(f"Empty samples            : {stats['empty']}")
    print(f"Formatting failures      : {stats['format_errors']}")
    print(f"Compilation failures     : {stats['compile_failures']}")
    print(f"Skipped because bin full : {stats['skipped_full_bins']}")
    print(f"C files saved under      : {OUTPUT_CODE_DIR}")
    print(f"Metadata saved to        : {OUTPUT_JSON}")

    missing_bins = []

    for bin_index in range(NUM_BINS):
        count = bin_counts[bin_index]

        if count < SAMPLES_PER_BIN:
            lower, upper = get_bin_range(bin_index)
            missing_bins.append(
                (
                    lower,
                    upper,
                    SAMPLES_PER_BIN - count,
                )
            )

    if missing_bins:
        print()
        print(
            "[WARN] Some length groups contain fewer than "
            f"{SAMPLES_PER_BIN} compilable programs:"
        )

        for lower, upper, missing in missing_bins:
            print(
                f"  - {lower}-{upper}: missing {missing}"
            )


if __name__ == "__main__":
    main()