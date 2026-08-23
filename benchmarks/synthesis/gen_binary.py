import os
import json
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, as_completed

from tqdm import tqdm

from echo.compiler import Compiler
from echo.configs import Config, config_from_environment
from echo.disassembler import DisAssembler
from echo.utils import format_c_code
from echo.normalize import normalize_c_code


def build_one(fname, item, default_cc, default_cc_flags):
    c = item["ref.c"]

    source_path = Path(".source") / f"{fname}.c"
    binary_path = Path(".binary") / f"{fname}.o"
    asm_path = Path(".s") / f"{fname}.s"
    all_asm_path = Path(".asm_all") / f"{fname}.s"

    code = format_c_code(c)
    code = normalize_c_code(code)

    source_path.write_text(code, encoding="utf-8")

    # 每个 worker 自己创建 Compiler / Config，避免线程安全问题
    compiler = Compiler()
    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    asm = compiler.apply(code, config, out_path=str(binary_path))

    if asm is None:
        raise RuntimeError(
            f"failed to build binary for {fname} "
            f"with compiler={default_cc}, flags={default_cc_flags}"
        )

    if not asm.splitlines() or asm.splitlines()[0].rstrip(":") != "func0":
        raise RuntimeError(f"filtered assembly for {fname} is not func0")
    asm_path.write_text(asm, encoding="utf-8")
    all_asm_path.write_text(
        DisAssembler().disassemble_image(binary_path),
        encoding="utf-8",
    )
    return fname


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    for directory in (".source", ".s", ".asm_all"):
        os.makedirs(directory, exist_ok=True)

    _, default_cc, default_cc_flag, default_cc_flags = config_from_environment()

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
