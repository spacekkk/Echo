import os
import re
import json
import glob
import shlex
import shutil
import subprocess
import tempfile
from pathlib import Path
from multiprocessing import Pool, cpu_count

from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import Config
from deps import *


# ---------------------------------------------------------------------------
# Environment-based compiler config
# ---------------------------------------------------------------------------

def get_bool_env(name, default=False):
    value = os.environ.get(name)
    if value is None:
        return default
    return value.strip().lower() in (
        "1",
        "true",
        "yes",
        "y",
        "on",
    )


DEFAULT_CC = os.environ.get("DEFAULT_CC", "gcc-12")
DEFAULT_CC_FLAG = os.environ.get("DEFAULT_CC_FLAG", "-O3")
DEFAULT_CC_FLAGS = shlex.split(DEFAULT_CC_FLAG)

config = Config(
    compiler=DEFAULT_CC,
    flags=DEFAULT_CC_FLAGS,
)

gcc = (
    DEFAULT_CC
    if os.path.exists(DEFAULT_CC)
    else (
        shutil.which(DEFAULT_CC)
        or shutil.which("gcc-12")
        or shutil.which("gcc")
        or "gcc"
    )
)

_CLANG = os.environ.get("DEFAULT_CLANG", "clang")

_CXX = (
    os.environ.get("CXX")
    or shutil.which("g++-12")
    or shutil.which("g++")
    or shutil.which("x86_64-linux-gnu-g++-12")
    or shutil.which("clang++-14")
    or "g++"
)

# Turn this on for llm4dec / slade.
need_header = get_bool_env(
    "NEED_HEADER",
    default=False,
)

GROUP_SIZE = 40


def _prediction_paths(
    decompile_dir,
    task_name,
    ext,
):
    primary = os.path.join(
        decompile_dir,
        f"{task_name}.{ext}",
    )

    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(
            glob.glob(
                os.path.join(
                    decompile_dir,
                    f"{task_name}.hyp*.{ext}",
                )
            )
        )
    )

    return paths


class _ClangLLAssembler:
    _ROOT = os.path.dirname(__file__)

    def __call__(
        self,
        c_deps,
        func_c_signature,
        func_assembly,
        cpp_wrapper,
    ):
        with tempfile.TemporaryDirectory() as workdir:
            exe_path = os.path.join(
                workdir,
                "prog.x",
            )
            ll_path = os.path.join(
                workdir,
                "func.ll",
            )
            obj_path = os.path.join(
                workdir,
                "func.o",
            )
            c_path = os.path.join(
                workdir,
                "deps.c",
            )
            cpp_path = os.path.join(
                workdir,
                "wrapper.cpp",
            )

            with open(
                ll_path,
                "w",
                encoding="utf-8",
            ) as f:
                f.write(func_assembly)

            subprocess.run(
                [
                    _CLANG,
                    "-O0",
                    "-c",
                    ll_path,
                    "-o",
                    obj_path,
                ],
                capture_output=True,
                timeout=30,
            )

            if not os.path.exists(obj_path):
                raise RuntimeError(
                    "clang .ll -> .o failed"
                )

            with open(
                c_path,
                "w",
                encoding="utf-8",
            ) as f:
                f.write(
                    c_deps
                    + f"\nextern {func_c_signature};\n"
                )

            cpp_src = re.sub(
                r'extern\s"C"\s\{\s.*\s\}',
                (
                    'extern "C" \n{\n#include "'
                    + c_path
                    + '"\n}\n'
                ),
                cpp_wrapper,
            )

            with open(
                cpp_path,
                "w",
                encoding="utf-8",
            ) as f:
                f.write(cpp_src)

            subprocess.run(
                [
                    _CXX,
                    "-fpermissive",
                    "-O0",
                    "-o",
                    exe_path,
                    cpp_path,
                    obj_path,
                    f"-I{self._ROOT}",
                ],
                capture_output=True,
                timeout=30,
                check=True,
            )

            stable = tempfile.NamedTemporaryFile(
                prefix="exebench_forklift_",
                suffix=".x",
                delete=False,
            )
            stable.close()

            shutil.copy2(
                exe_path,
                stable.name,
            )
            os.chmod(
                stable.name,
                0o755,
            )

            return Path(stable.name)


def _clang_asm_from_ll(
    ll_src,
    disassembler,
):
    with tempfile.TemporaryDirectory() as workdir:
        ll_path = os.path.join(
            workdir,
            "task.ll",
        )
        bin_path = os.path.join(
            workdir,
            "task.o",
        )

        with open(
            ll_path,
            "w",
            encoding="utf-8",
        ) as f:
            f.write(ll_src)

        subprocess.run(
            [
                _CLANG,
                *DEFAULT_CC_FLAGS,
                "-c",
                ll_path,
                "-o",
                bin_path,
            ],
            capture_output=True,
            timeout=30,
        )

        if not os.path.exists(bin_path):
            return None

        return disassembler.apply(bin_path)


def _clang_asm_from_c(
    c_src,
    disassembler,
):
    with tempfile.TemporaryDirectory() as workdir:
        c_path = os.path.join(
            workdir,
            "task.c",
        )
        bin_path = os.path.join(
            workdir,
            "task.o",
        )

        with open(
            c_path,
            "w",
            encoding="utf-8",
        ) as f:
            f.write(c_src)

        subprocess.run(
            [
                _CLANG,
                *DEFAULT_CC_FLAGS,
                "-c",
                c_path,
                "-o",
                bin_path,
            ],
            capture_output=True,
            timeout=30,
        )

        if not os.path.exists(bin_path):
            return None

        return disassembler.apply(bin_path)


psychec_gen_path = "../../../psychec/psychecgen"
psychec_solver_path = "../../../psychec/psychecsolver-exe"


def infer_header(c_path: str) -> str:
    c_file = Path(c_path)

    if c_file.suffix != ".c":
        raise ValueError(
            f"Expected a .c file, got: {c_path}"
        )

    header_path = c_file.with_suffix(".h")
    cstr_path = c_file.with_suffix(".cstr")

    subprocess.run(
        [
            psychec_gen_path,
            str(c_file),
            "-o",
            str(cstr_path),
        ],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    subprocess.run(
        [
            psychec_solver_path,
            "-i",
            str(cstr_path),
            "-o",
            str(header_path),
        ],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    return header_path.read_text(
        encoding="utf-8"
    )


def _run_all_io_pairs(
    row,
    pred,
    is_forklift,
):
    io_pairs = row.get("synth_io_pairs") or {}
    synth_deps = row.get("synth_deps") or ""

    dummy_funcs = (
        io_pairs.get("dummy_funcs")
        or []
    )
    inputs = (
        io_pairs.get("input")
        or []
    )
    outputs = (
        io_pairs.get("output")
        or []
    )

    io_limit = row.get("_io_limit")

    if io_limit is not None:
        dummy_funcs = dummy_funcs[:io_limit]
        inputs = inputs[:io_limit]
        outputs = outputs[:io_limit]

    if (
        not dummy_funcs
        or not inputs
        or not outputs
    ):
        return False

    wrappers = {}

    for dummy_funcs_src, inp, expected in zip(
        dummy_funcs,
        inputs,
        outputs,
    ):
        try:
            if dummy_funcs_src not in wrappers:
                if is_forklift:
                    wrappers[dummy_funcs_src] = Wrapper(
                        c_deps=(
                            synth_deps
                            + "\n"
                            + dummy_funcs_src
                        ),
                        func_c_signature=(
                            row["func_head_types"]
                            .replace("extern", "")
                        ),
                        func_assembly=pred,
                        cpp_wrapper=row[
                            "synth_exe_wrapper"
                        ],
                        assembler_backend=(
                            _ClangLLAssembler()
                        ),
                    )

                else:
                    pred_deps = pred

                    if row.get(
                        "_include_synth_deps_for_c",
                        False,
                    ):
                        pred_deps = (
                            synth_deps
                            + "\n"
                            + pred_deps
                        )

                    wrappers[dummy_funcs_src] = Wrapper(
                        c_deps=(
                            pred_deps
                            + "\n"
                            + dummy_funcs_src
                        ),
                        func_c_signature=(
                            row["func_head_types"]
                            .replace("extern", "")
                        ),
                        func_assembly=None,
                        cpp_wrapper=row[
                            "synth_exe_wrapper"
                        ],
                    )

            observed_output = wrappers[
                dummy_funcs_src
            ](
                exebench_dict_to_dict(inp)
            )

            if not diff_io(
                observed_output=observed_output,
                expected_output=(
                    exebench_dict_to_dict(expected)
                ),
            ):
                return False

        except Exception:
            return False

    return True


def worker(row):
    cc = Compiler()

    task_name = row["task_name"]
    decompile_dir = row.get(
        "_decompile_dir",
        ".decompile",
    )
    is_forklift = row.get(
        "_is_forklift",
        False,
    )
    needs_header = row.get(
        "_needs_header",
        need_header,
    )

    try:
        bin_path = f".binary/{task_name}.o"

        pred_paths = _prediction_paths(
            decompile_dir,
            task_name,
            "ll" if is_forklift else "c",
        )

        if not pred_paths:
            return None

        # ---------------------------------------------------------------
        # Assembly comparison
        # ---------------------------------------------------------------

        if is_forklift:
            synth_deps = (
                row.get("synth_deps")
                or ""
            )
            func_def = row.get(
                "func_def",
                "",
            )

            gt_src = (
                synth_deps.rstrip()
                + "\n"
                + func_def
                if synth_deps.strip()
                else func_def
            )

            gt_asm = _clang_asm_from_c(
                gt_src,
                cc.disassembler,
            )

            if gt_asm is None:
                return None

        else:
            gt_asm = cc.disassembler.apply(
                bin_path
            )

        best_dist = None

        for pred_path in pred_paths:
            with open(
                pred_path,
                "r",
                encoding="utf-8",
            ) as f:
                pred = f.read()

            if is_forklift:
                asm = _clang_asm_from_ll(
                    pred,
                    cc.disassembler,
                )

                if asm is None:
                    continue

            else:
                if needs_header:
                    header = infer_header(
                        pred_path
                    )
                    pred = (
                        header
                        + "\n"
                        + pred
                    )

                asm = cc.apply(
                    pred,
                    config,
                )

                if asm is None:
                    continue

            dist = edit_dist(
                gt_asm,
                asm,
            )

            if best_dist is None:
                best_dist = dist
            else:
                best_dist = min(
                    best_dist,
                    dist,
                )

            if dist == 0:
                return (
                    task_name,
                    dist,
                    True,
                    True,
                )

            if _run_all_io_pairs(
                row,
                pred,
                is_forklift,
            ):
                return (
                    task_name,
                    dist,
                    True,
                    False,
                )

        if best_dist is None:
            return None

        return (
            task_name,
            best_dist,
            False,
            False,
        )

    except Exception:
        return None


def print_group_match_rates(
    data,
    results,
    group_size=40,
):
    """
    Report exact-match rate for each sequential group.

    Groups follow the original order in data.json:

        data[0:40]
        data[40:80]
        ...

    Missing or failed tasks count as non-matches.
    """
    print()
    print("=" * 80)
    print(
        f"Exact-match rate by sequential groups "
        f"of {group_size} tasks"
    )
    print("=" * 80)

    for group_start in range(
        0,
        len(data),
        group_size,
    ):
        group_rows = data[
            group_start:
            group_start + group_size
        ]
        group_results = results[
            group_start:
            group_start + group_size
        ]

        group_total = len(group_rows)
        group_matches = 0
        group_valid = 0
        group_evaluated = 0
        group_dists = []

        for result in group_results:
            if result is None:
                continue

            (
                _,
                dist,
                valid,
                match,
            ) = result

            group_evaluated += 1
            group_dists.append(dist)

            if valid:
                group_valid += 1

            if match:
                group_matches += 1

        match_rate = (
            group_matches / group_total
            if group_total > 0
            else float("nan")
        )

        exe_rate = (
            group_valid / group_total
            if group_total > 0
            else float("nan")
        )

        avg_dist = (
            sum(group_dists)
            / len(group_dists)
            if group_dists
            else float("nan")
        )

        group_end = (
            group_start
            + group_total
            - 1
        )

        first_task = (
            group_rows[0]["task_name"]
            if group_rows
            else "N/A"
        )
        last_task = (
            group_rows[-1]["task_name"]
            if group_rows
            else "N/A"
        )

        print(
            f"group {group_start // group_size:02d} "
            f"[{group_start:03d}-{group_end:03d}] "
            f"({first_task}--{last_task}): "
            f"match_rate={match_rate:.4f} "
            f"({group_matches}/{group_total}), "
            f"exe_rate={exe_rate:.4f} "
            f"({group_valid}/{group_total}), "
            f"evaluated={group_evaluated}/{group_total}, "
            f"avg_dist={avg_dist:.4f}"
        )


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-m",
        "--model",
        default="pdec",
        help=(
            "Model name: 'pdec' -> .decompile/, "
            "'slade' -> .decompile_slade/, etc."
        ),
    )

    parser.add_argument(
        "--group-size",
        type=int,
        default=GROUP_SIZE,
        help=(
            "Number of sequential tasks per group. "
            "Default: 40."
        ),
    )

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=cpu_count(),
        help="Number of worker processes.",
    )

    args = parser.parse_args()

    if args.group_size <= 0:
        raise ValueError(
            f"--group-size must be positive, "
            f"got {args.group_size}"
        )

    if args.jobs <= 0:
        raise ValueError(
            f"--jobs must be positive, "
            f"got {args.jobs}"
        )

    decompile_dir = (
        ".decompile"
        if args.model == "pdec"
        else f".decompile_{args.model}"
    )

    with open(
        "data.json",
        "r",
        encoding="utf-8",
    ) as f:
        data = json.load(f)

    is_forklift = args.model.startswith(
        "forklift"
    )
    is_slade = args.model == "slade"

    for row in data:
        row["_decompile_dir"] = (
            decompile_dir
        )
        row["_is_forklift"] = (
            is_forklift
        )
        row["_needs_header"] = (
            need_header
            and not is_slade
        )
        row[
            "_include_synth_deps_for_c"
        ] = is_slade
        row["_io_limit"] = (
            10
            if is_slade
            else None
        )

    print(
        f"[config] DEFAULT_CC      = "
        f"{DEFAULT_CC}"
    )
    print(
        f"[config] resolved gcc    = "
        f"{gcc}"
    )
    print(
        f"[config] DEFAULT_CC_FLAG = "
        f"{DEFAULT_CC_FLAG}"
    )
    print(
        f"[config] parsed flags    = "
        f"{DEFAULT_CC_FLAGS}"
    )
    print(
        f"[config] DEFAULT_CLANG   = "
        f"{_CLANG}"
    )
    print(
        f"[config] NEED_HEADER     = "
        f"{need_header}"
    )
    print(
        f"[config] workers         = "
        f"{args.jobs}"
    )
    print(
        f"[config] group size      = "
        f"{args.group_size}"
    )

    with Pool(args.jobs) as pool:
        # pool.map preserves the original order of data.
        results = list(
            pool.map(
                worker,
                data,
            )
        )

    valid_tasks = []
    matches = []
    dists = []

    for row, result in zip(
        data,
        results,
    ):
        expected_task_name = row["task_name"]

        if result is None:
            print(
                [
                    expected_task_name,
                    None,
                    False,
                    False,
                ]
            )
            continue

        (
            task_name,
            dist,
            valid,
            match,
        ) = result

        dists.append(dist)

        if valid:
            valid_tasks.append(
                task_name
            )

        if match:
            matches.append(
                task_name
            )

        print(
            [
                task_name,
                dist,
                valid,
                match,
            ]
        )

    total_tasks = len(data)
    evaluated_tasks = len(dists)

    exe_ratio = (
        len(valid_tasks) / total_tasks
        if total_tasks > 0
        else float("nan")
    )

    match_ratio = (
        len(matches) / total_tasks
        if total_tasks > 0
        else float("nan")
    )

    avg_dist = (
        sum(dists) / len(dists)
        if dists
        else float("nan")
    )

    print(
        f"\n[exebench/{args.model}] "
        f"Evaluated {evaluated_tasks}/{total_tasks} tasks "
        f"({total_tasks - evaluated_tasks} "
        f"missing or failed from {decompile_dir}/)"
    )

    print(
        "exe ratio    : %.4f"
        % exe_ratio
    )
    print(
        "match ratio  : %.4f"
        % match_ratio
    )
    print(
        "avg dist     : %.4f"
        % avg_dist
    )

    print_group_match_rates(
        data=data,
        results=results,
        group_size=args.group_size,
    )