import os
import json
import shlex
from tqdm import tqdm

from pdec.utils import format_c_code
from pdec.normalize import normalize_c_code
from pdec.compiler import Compiler
from pdec.configs import Config


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    compiler = Compiler()
    config, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")

    failures = []

    for _, row in tqdm(enumerate(data), total=len(data)):
        fname = row["task_name"]
        c_path = f".c/{fname}.c"
        o_path = f".binary/{fname}.o"

        func_dep = row.get("real_deps", "")
        func_body = row.get("func_def", "")

        code = (func_dep + "\n" + func_body) if func_dep else func_body
        code = format_c_code(code)
        code = normalize_c_code(code)

        with open(c_path, "w") as f:
            f.write(code)

        asm = compiler.apply(code, config, out_path=o_path)
        if asm is None:
            failures.append(fname)

    if failures:
        print(
            f"[warn] failed to build {len(failures)}/{len(data)} binaries: "
            + ", ".join(failures)
        )
