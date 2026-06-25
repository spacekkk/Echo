import os
import re
import shutil
import subprocess
import tempfile
import json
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
    os.makedirs(".code", exist_ok=True)

    saved = 0
    datas = []
    splits = ["test_synth", "valid_synth"]
    for split in splits:
        dataset_synth = load_dataset("exebench", split="valid_synth")
        for idx, row in enumerate(dataset_synth):
            row = finalize_row(row, saved)
            if "/openssl/" not in row["path"] and\
                "/sqlite/" not in row["path"] and \
                "/gcc/" not in row["path"] and \
                "/FFmpeg/" not in row["path"]:
                continue 
            code = row["synth_deps"] + row["func_def"]
        # print(row["path"])
            valid, err = gcc_compile(code, gcc="gcc", cflags=["-O3"])

            if valid:
                code_path = os.path.join(".code", f"{row['task_name']}.c")
                with open(code_path, "w", encoding="utf-8") as f:
                    f.write(code)
                saved += 1
                print([idx, True, saved])
                datas.append(row)
                if saved >= 200:
                    break
            else:
                print([idx, False, saved])
                print(err)

        with open("data.json", "w", encoding="utf-8") as f:
            json.dump(datas, f, indent=2, ensure_ascii=False)