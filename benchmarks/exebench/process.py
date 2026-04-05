import json
import re
from concurrent.futures import ProcessPoolExecutor, wait, FIRST_COMPLETED
from datasets import load_dataset

from deps import *
from pdec.compiler import Compiler
from pdec.configs import Config


RENAME_KEYS = [
    "func_def",
    "func_head",
    "func_head_types",
    "synth_deps",
    "real_deps",
    "synth_exe_wrapper",
    "real_exe_wrapper",
]


def rename_func_in_text(text, old_name, new_name="func0"):
    if text is None or not isinstance(text, str):
        return text
    return re.sub(rf"\b{re.escape(old_name)}\s*\(", f"{new_name}(", text)


def process_row(args):
    idx, row, prefix = args
    row = dict(row)

    io_key = f"{prefix}_io_pairs"
    deps_key = f"{prefix}_deps"
    wrapper_key = f"{prefix}_exe_wrapper"

    cc = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])

    parts = [row[deps_key]]
    dummy_funcs = row[io_key].get("dummy_funcs")
    if dummy_funcs and dummy_funcs[0] is not None:
        parts.append(dummy_funcs[0])
    parts.append(row["func_def"])
    c_deps_code = "\n".join(parts)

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

    if valid:
        try:
            code = row[deps_key] + "\n" + row["func_def"]
            asm = cc.apply(code, config)
            if asm is None or len(asm.split("\n")) <= 5:
                valid = False
        except Exception:
            valid = False

    print([idx, valid])
    return idx, row, valid


def finalize_row(row, task_idx):
    row = dict(row)
    old_name = row.get("fname")

    if old_name:
        for key in RENAME_KEYS:
            if key in row and row[key] is not None:
                row[key] = rename_func_in_text(row[key], old_name, "func0")

    row.pop("asm", None)
    row["fname"] = "func0"
    row["task_name"] = f"task_{task_idx}"
    return row


def collect_valid_rows(dataset, prefix, need_count, max_workers=32, prefetch=64):
    def row_iter():
        for idx, row in enumerate(dataset):
            yield idx, dict(row), prefix

    it = row_iter()
    selected = []
    running = {}

    with ProcessPoolExecutor(max_workers=max_workers) as ex:
        for _ in range(min(prefetch, max_workers * 2)):
            try:
                args = next(it)
            except StopIteration:
                break
            fut = ex.submit(process_row, args)
            running[fut] = args[0]

        while running and len(selected) < need_count:
            done, _ = wait(running.keys(), return_when=FIRST_COMPLETED)

            for fut in done:
                running.pop(fut, None)
                idx, row, valid = fut.result()
                if valid:
                    selected.append((idx, row))

            while len(running) < min(prefetch, max_workers * 2) and len(selected) < need_count:
                try:
                    args = next(it)
                except StopIteration:
                    break
                fut = ex.submit(process_row, args)
                running[fut] = args[0]

        for fut in running:
            fut.cancel()

    selected.sort(key=lambda x: x[0])
    return [row for _, row in selected[:need_count]]


if __name__ == "__main__":
    dataset_real = load_dataset("exebench", split="test_real")
    dataset_synth = load_dataset("exebench", split="test_synth")

    real_rows = collect_valid_rows(dataset_real, "real", need_count=100, max_workers=32, prefetch=64)
    synth_rows = collect_valid_rows(dataset_synth, "synth", need_count=100, max_workers=32, prefetch=64)

    datas = []

    for row in real_rows:
        datas.append(finalize_row(row, len(datas)))

    for row in synth_rows:
        datas.append(finalize_row(row, len(datas)))

    with open("data.json", "w", encoding="utf-8") as f:
        json.dump(datas, f, indent=2, ensure_ascii=False)