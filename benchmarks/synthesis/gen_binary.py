import os
import json
import shlex
from concurrent.futures import ThreadPoolExecutor, as_completed

from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import format_c_code
from pdec.normalize import normalize_c_code


def get_default_config():
    default_cc = os.environ["DEFAULT_CC"]
    default_cc_flag = os.environ["DEFAULT_CC_FLAG"]
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def build_one(fname, item, default_cc, default_cc_flags):
    c = item["ref.c"]

    c_path = f".c/{fname}.c"
    o_path = f".binary/{fname}.o"

    code = format_c_code(c)
    code = normalize_c_code(code)

    with open(c_path, "w") as f:
        f.write(code)

    # 每个 worker 自己创建 Compiler / Config，避免线程安全问题
    compiler = Compiler()
    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    asm = compiler.apply(code, config, out_path=o_path)

    if asm is None:
        raise RuntimeError(
            f"failed to build binary for {fname} "
            f"with compiler={default_cc}, flags={default_cc_flags}"
        )

    return fname


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    _, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")

    # 可以通过环境变量控制并发数
    num_workers = int(os.environ.get("NUM_WORKERS", os.cpu_count()))

    print(f"[config] NUM_WORKERS     = {num_workers}")

    with ThreadPoolExecutor(max_workers=num_workers) as executor:
        futures = {
            executor.submit(
                build_one,
                fname,
                data[fname],
                default_cc,
                default_cc_flags,
            ): fname
            for fname in data
        }

        for future in tqdm(
            as_completed(futures),
            total=len(futures),
            desc="building",
        ):
            fname = futures[future]

            try:
                future.result()
            except Exception as e:
                raise RuntimeError(f"failed on {fname}") from e