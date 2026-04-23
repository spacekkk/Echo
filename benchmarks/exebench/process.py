import os
import re
import shutil
import subprocess
import tempfile
from datasets import load_dataset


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


def gcc_compile(code, gcc="gcc", cflags=None):
    if cflags is None:
        cflags = ["-O3"]

    tmpdir = tempfile.mkdtemp()
    try:
        c_path = os.path.join(tmpdir, "test.c")
        o_path = os.path.join(tmpdir, "test.o")

        with open(c_path, "w", encoding="utf-8") as f:
            f.write(code)

        cmd = [gcc, *cflags, "-c", c_path, "-o", o_path]
        result = subprocess.run(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        return result.returncode == 0, result.stderr
    except Exception as e:
        return False, str(e)
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


if __name__ == "__main__":
    dataset_synth = load_dataset("exebench", split="test_synth")

    os.makedirs(".code", exist_ok=True)

    saved = 0
    for idx, row in enumerate(dataset_synth):
        row = finalize_row(row, saved)
        code = row["synth_deps"] + row["func_def"]

        valid, err = gcc_compile(code, gcc="gcc", cflags=["-O3"])

        if valid:
            code_path = os.path.join(".code", f"{row['task_name']}.c")
            with open(code_path, "w", encoding="utf-8") as f:
                f.write(code)
            saved += 1
            print([idx, True, saved])
            if saved >= 5000:
                break
        else:
            print([idx, False, saved])
            print(err)