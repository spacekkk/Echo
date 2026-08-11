import json
import os
import shlex
from concurrent.futures import ProcessPoolExecutor, as_completed
from multiprocessing import get_context
from pathlib import Path

from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.normalize import normalize_c_code
from pdec.utils import format_c_code


def get_default_config_values():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    return default_cc, default_cc_flag, default_cc_flags


def build_one(row, default_cc, default_cc_flags):
    """Compile one task in a worker process."""
    task_name = row["task_name"]
    c_path = Path(".c") / f"{task_name}.c"
    o_path = Path(".binary") / f"{task_name}.o"

    func_dep = row.get("real_deps", "")
    func_body = row.get("func_def", "")

    code = f"{func_dep}\n{func_body}" if func_dep else func_body
    code = format_c_code(code)
    code = normalize_c_code(code)

    try:
        c_path.write_text(code, encoding="utf-8")

        config = Config(
            compiler=default_cc,
            flags=list(default_cc_flags),
        )
        compiler = Compiler()
        asm = compiler.apply(code, config, out_path=str(o_path))
    except Exception as exc:
        return task_name, f"{type(exc).__name__}: {exc}"

    if asm is None:
        return task_name, "Compiler.apply returned None"

    return task_name, None


def main():
    with open("data.json", "r", encoding="utf-8") as f:
        data = json.load(f)

    Path(".binary").mkdir(parents=True, exist_ok=True)
    Path(".c").mkdir(parents=True, exist_ok=True)

    default_cc, default_cc_flag, default_cc_flags = (
        get_default_config_values()
    )

    try:
        num_workers = int(
            os.environ.get("NUM_WORKERS", str(os.cpu_count() or 1))
        )
    except ValueError as exc:
        raise ValueError("NUM_WORKERS must be an integer") from exc
    num_workers = max(1, num_workers)

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")
    print(f"[config] NUM_WORKERS     = {num_workers}")

    failures = []
    mp_context = get_context("spawn")

    with ProcessPoolExecutor(
        max_workers=num_workers,
        mp_context=mp_context,
    ) as executor:
        future_to_task = {
            executor.submit(
                build_one,
                row,
                default_cc,
                default_cc_flags,
            ): row["task_name"]
            for row in data
        }

        for future in tqdm(
            as_completed(future_to_task),
            total=len(future_to_task),
            desc="Building",
            unit="task",
        ):
            task_name = future_to_task[future]
            try:
                _, error = future.result()
            except Exception as exc:
                error = f"worker failure: {type(exc).__name__}: {exc}"

            if error is not None:
                failures.append((task_name, error))

    if failures:
        print(f"[warn] failed to build {len(failures)}/{len(data)} binaries")
        for task_name, error in failures:
            print(f"  - {task_name}: {error}")


if __name__ == "__main__":
    main()
