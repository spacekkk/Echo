import json
import os
from concurrent.futures import ProcessPoolExecutor, as_completed
from multiprocessing import get_context
from pathlib import Path

from tqdm import tqdm

from echo.compiler import Compiler
from echo.configs import Config, config_from_environment
from echo.disassembler import DisAssembler
from echo.normalize import normalize_c_code
from echo.utils import format_c_code


def build_one(
    item: dict,
    default_cc: str,
    default_cc_flags: list[str],
) -> dict:
    """
    Compile one task and write its C source, object file, and assembly output.

    Compiler and Config are created inside each worker process to avoid
    sharing mutable state between processes.
    """
    task_name = item["task_name"]

    source_path = Path(".source") / f"{task_name}.c"
    o_path = Path(".binary") / f"{task_name}.o"
    s_path = Path(".s") / f"{task_name}.s"
    all_asm_path = Path(".asm_all") / f"{task_name}.s"

    func_dep = item.get("func_dep", "")
    func = item.get("func", "")

    code = f"{func_dep}\n{func}" if func_dep else func
    code = format_c_code(code)
    code = normalize_c_code(code)

    try:
        source_path.write_text(code, encoding="utf-8")

        config = Config(
            compiler=default_cc,
            flags=list(default_cc_flags),
        )
        compiler = Compiler()

        asm = compiler.apply(
            code,
            config,
            out_path=str(o_path),
        )

        if asm is None:
            return {
                "task_name": task_name,
                "success": False,
                "error": (
                    "Compiler.apply returned None "
                    f"with compiler={default_cc}, "
                    f"flags={default_cc_flags}"
                ),
            }

        if not isinstance(asm, str):
            asm = str(asm)

        if not asm.splitlines() or asm.splitlines()[0].rstrip(":") != "func0":
            raise RuntimeError("filtered assembly is not func0")
        s_path.write_text(asm, encoding="utf-8")
        all_asm_path.write_text(
            DisAssembler().disassemble_image(o_path),
            encoding="utf-8",
        )

        return {
            "task_name": task_name,
            "success": True,
            "error": None,
        }

    except Exception as exc:
        return {
            "task_name": task_name,
            "success": False,
            "error": f"{type(exc).__name__}: {exc}",
        }


def main():
    with open("data.json", "r", encoding="utf-8") as f:
        data = json.load(f)

    if not isinstance(data, list):
        raise TypeError("data.json must contain a JSON list")

    Path(".binary").mkdir(parents=True, exist_ok=True)
    for directory in (".source", ".s", ".asm_all"):
        Path(directory).mkdir(parents=True, exist_ok=True)

    _, default_cc, default_cc_flag, default_cc_flags = config_from_environment()

    default_workers = os.cpu_count() or 1

    try:
        num_workers = int(
            os.environ.get("NUM_WORKERS", str(default_workers))
        )
    except ValueError as exc:
        raise ValueError("NUM_WORKERS must be an integer") from exc

    num_workers = max(1, num_workers)

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")
    print(f"[config] NUM_WORKERS     = {num_workers}")

    # Duplicate task names would cause workers to overwrite the same files.
    task_names = [item["task_name"] for item in data]
    duplicate_names = sorted(
        {
            name
            for name in task_names
            if task_names.count(name) > 1
        }
    )

    if duplicate_names:
        raise ValueError(
            "duplicate task_name values would overwrite output files: "
            + ", ".join(duplicate_names)
        )

    failures = []

    # spawn avoids inheriting potentially unsafe Compiler state.
    mp_context = get_context("spawn")

    with ProcessPoolExecutor(
        max_workers=num_workers,
        mp_context=mp_context,
    ) as executor:
        future_to_task = {
            executor.submit(
                build_one,
                item,
                default_cc,
                default_cc_flags,
            ): item["task_name"]
            for item in data
        }

        with tqdm(
            total=len(future_to_task),
            desc="Building",
            unit="task",
        ) as progress:
            for future in as_completed(future_to_task):
                task_name = future_to_task[future]

                try:
                    result = future.result()
                except Exception as exc:
                    failures.append(
                        {
                            "task_name": task_name,
                            "success": False,
                            "error": (
                                f"worker failure: "
                                f"{type(exc).__name__}: {exc}"
                            ),
                        }
                    )
                else:
                    if not result["success"]:
                        failures.append(result)

                progress.update(1)

    succeeded = len(data) - len(failures)

    print(
        f"[result] succeeded={succeeded} "
        f"failed={len(failures)} "
        f"total={len(data)}"
    )

    if failures:
        failure_path = Path("build_failures.json")
        failure_path.write_text(
            json.dumps(
                failures,
                ensure_ascii=False,
                indent=2,
            ),
            encoding="utf-8",
        )

        print("[failed tasks]")
        for failure in failures:
            print(
                f"  - {failure['task_name']}: "
                f"{failure['error']}"
            )

        print(
            f"[warn] failure details written to "
            f"{failure_path}"
        )
        raise SystemExit(1)

    print("[ok] all tasks compiled successfully")


if __name__ == "__main__":
    main()
