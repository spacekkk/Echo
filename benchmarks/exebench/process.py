import argparse
import json
import os
import pickle
import re
from concurrent.futures import ProcessPoolExecutor
from multiprocessing import get_context
from pathlib import Path
from datasets import Dataset, load_dataset

from deps import *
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

EXCLUDED_ASM_PATH = (
    Path(__file__).resolve().parent
    / "../../scripts/sft/exebench_asm_set.pkl"
).resolve()
ASM_TARGET = "real_gcc_x86_O3"


def rename_func_in_text(text, old_name, new_name="func0"):
    if text is None or not isinstance(text, str):
        return text
    return re.sub(rf"\b{re.escape(old_name)}\s*\(", f"{new_name}(", text)


def process_row(idx, row, prefix):
    row = dict(row)

    io_key = f"{prefix}_io_pairs"
    deps_key = f"{prefix}_deps"
    wrapper_key = f"{prefix}_exe_wrapper"

    parts = [row[deps_key]]
    dummy_funcs = row[io_key].get("dummy_funcs")
    if dummy_funcs and dummy_funcs[0] is not None:
        parts.append(dummy_funcs[0])
    parts.append(row["func_def"])
    c_deps_code = "\n".join(parts)
    c_deps_code = format_c_code(c_deps_code)

    valid = False
    try:
        wrapper = Wrapper(
            c_deps=c_deps_code,
            func_c_signature=row["func_head_types"].replace("extern", ""),
            func_assembly=None,
            cpp_wrapper=row[wrapper_key],
        )

        observed_output = wrapper(
            exebench_dict_to_dict(row[io_key]["input"][0])
        )
        valid = diff_io(
            observed_output=observed_output,
            expected_output=exebench_dict_to_dict(row[io_key]["output"][0]),
        )
    except Exception:
        valid = False

    print([idx, valid])
    return row, valid


def process_row_task(task):
    return process_row(*task)


def finalize_row(row, task_idx):
    row = dict(row)
    old_name = row.get("fname")

    if old_name:
        for key in RENAME_KEYS:
            if key in row and row[key] is not None:
                row[key] = rename_func_in_text(row[key], old_name, "func0")

    asm = row.get("asm")
    if old_name and isinstance(asm, dict):
        asm["code"] = [
            re.sub(rf"\b{re.escape(old_name)}\b", "func0", code)
            if isinstance(code, str)
            else code
            for code in (asm.get("code") or [])
        ]
    row["fname"] = "func0"
    row["task_name"] = f"task_{task_idx}"
    return row


def load_excluded_asms(path):
    with path.open("rb") as f:
        excluded_asms = pickle.load(f)

    if not isinstance(excluded_asms, set):
        raise TypeError(f"Expected an asm set in {path}, got {type(excluded_asms).__name__}")
    return excluded_asms


def get_task_asm(row):
    asm = row.get("asm")
    if not isinstance(asm, dict):
        return None

    targets = asm.get("target") or []
    codes = asm.get("code") or []
    try:
        target_idx = targets.index(ASM_TARGET)
        return codes[target_idx]
    except (ValueError, IndexError):
        return None


def collect_valid_rows(dataset, prefix, need_count, excluded_asms, workers):
    selected = []
    seen_asms = set()
    dataset_iter = iter(enumerate(dataset))
    batch_size = workers * 2
    exhausted = False

    # The large excluded_asms set stays in the main process. Only rows that pass
    # the cheap asm filters are sent to worker processes for execution checks.
    with ProcessPoolExecutor(
        max_workers=workers,
        mp_context=get_context("spawn"),
    ) as executor:
        while len(selected) < need_count and not exhausted:
            batch = []
            while len(batch) < batch_size:
                try:
                    idx, row = next(dataset_iter)
                except StopIteration:
                    exhausted = True
                    break

                asm = get_task_asm(row)
                if asm is None or asm in excluded_asms or asm in seen_asms:
                    continue

                # Reserve the asm before submitting it so duplicates cannot be
                # processed concurrently or selected twice.
                seen_asms.add(asm)
                batch.append((idx, dict(row), prefix))

            if not batch:
                continue

            for row, valid in executor.map(process_row_task, batch):
                if valid:
                    selected.append(row)
                    if len(selected) >= need_count:
                        break

    if len(selected) < need_count:
        raise RuntimeError(
            f"Only found {len(selected)} valid tasks with unique, non-excluded asm; "
            f"need {need_count}"
        )

    return selected


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--workers",
        type=int,
        default=min(16, os.cpu_count() or 1),
        help="Number of parallel validation processes (default: up to 16)",
    )
    parser.add_argument(
        "--dataset-arrow",
        type=Path,
        help="Load test_real directly from a cached Arrow file",
    )
    args = parser.parse_args()
    if args.workers < 1:
        parser.error("--workers must be at least 1")

    if args.dataset_arrow:
        dataset_synth = Dataset.from_file(str(args.dataset_arrow))
    else:
        dataset_synth = load_dataset(
            "exebench",
            split="test_real",
            trust_remote_code=True,
        )
    excluded_asms = load_excluded_asms(EXCLUDED_ASM_PATH)

    synth_rows = collect_valid_rows(
        dataset_synth,
        "real",
        need_count=200,
        excluded_asms=excluded_asms,
        workers=args.workers,
    )

    datas = []
    for row in synth_rows:
        datas.append(finalize_row(row, len(datas)))

    with open("data.json", "w", encoding="utf-8") as f:
        json.dump(datas, f, indent=2, ensure_ascii=False)
