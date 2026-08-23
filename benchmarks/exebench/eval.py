import os
import re
import json
import glob
import sys
import shlex
import shutil
import subprocess
import tempfile
from pathlib import Path
from multiprocessing import get_context

from echo.compiler import Compiler
from echo.utils import edit_dist
from echo.configs import Config, prediction_configs
from deps import *


# ---------------------------------------------------------------------------
# Environment-based compiler config
# ---------------------------------------------------------------------------

DEFAULT_CC = os.environ["DEFAULT_CC"]
DEFAULT_CC_FLAG = os.environ["DEFAULT_CC_FLAG"]
DEFAULT_CC_FLAGS = shlex.split(DEFAULT_CC_FLAG)

config = Config(
    compiler=DEFAULT_CC,
    flags=DEFAULT_CC_FLAGS,
)

gcc = (
    DEFAULT_CC
    if os.path.exists(DEFAULT_CC)
    else shutil.which(DEFAULT_CC) or shutil.which("gcc-12") or shutil.which("gcc") or "gcc"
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

NUM_WORKERS = int(os.environ.get("NUM_WORKERS", "8"))

NUM_WORKERS = int(os.environ.get("NUM_WORKERS", "8"))

# Turn this on for llm4dec / slade
need_header = False


def _prediction_paths(decompile_dir, task_name, ext):
    primary = os.path.join(decompile_dir, f"{task_name}.{ext}")
    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(glob.glob(os.path.join(decompile_dir, f"{task_name}.hyp*.{ext}")))
    )

    return paths


class _ClangLLAssembler:
    _ROOT = os.path.dirname(__file__)

    def __call__(self, c_deps, func_c_signature, func_assembly, cpp_wrapper):
        with tempfile.TemporaryDirectory() as workdir:
            exe_path = os.path.join(workdir, "prog.x")
            ll_path = os.path.join(workdir, "func.ll")
            obj_path = os.path.join(workdir, "func.o")
            c_path = os.path.join(workdir, "deps.c")
            cpp_path = os.path.join(workdir, "wrapper.cpp")

            with open(ll_path, "w", encoding="utf-8") as f:
                f.write(func_assembly)

            result = subprocess.run(
                [_CLANG, "-O0", "-c", ll_path, "-o", obj_path],
                capture_output=True,
                text=True,
                timeout=30,
            )

            if result.returncode != 0 or not os.path.exists(obj_path):
                raise RuntimeError(
                    "clang .ll -> .o failed\n"
                    + result.stderr
                )

            with open(c_path, "w", encoding="utf-8") as f:
                f.write(c_deps + f"\nextern {func_c_signature};\n")

            cpp_src = re.sub(
                r'extern\s"C"\s\{\s.*\s\}',
                'extern "C" \n{\n#include "' + c_path + '"\n}\n',
                cpp_wrapper,
            )

            with open(cpp_path, "w", encoding="utf-8") as f:
                f.write(cpp_src)

            result = subprocess.run(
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
                text=True,
                timeout=30,
            )

            if result.returncode != 0 or not os.path.exists(exe_path):
                raise RuntimeError(
                    f"{_CXX} wrapper compile/link failed\n"
                    + result.stderr
                )

            stable = tempfile.NamedTemporaryFile(
                prefix="exebench_forklift_", suffix=".x", delete=False
            )
            stable.close()

            shutil.copy2(exe_path, stable.name)
            os.chmod(stable.name, 0o755)

            return Path(stable.name)


def _clang_asm_from_ll(ll_src, disassembler):
    with tempfile.TemporaryDirectory() as workdir:
        ll_path = os.path.join(workdir, "task.ll")
        bin_path = os.path.join(workdir, "task.o")

        with open(ll_path, "w", encoding="utf-8") as f:
            f.write(ll_src)

        result = subprocess.run(
            [_CLANG, *DEFAULT_CC_FLAGS, "-c", ll_path, "-o", bin_path],
            capture_output=True,
            text=True,
            timeout=30,
        )

        if result.returncode != 0 or not os.path.exists(bin_path):
            return None

        try:
            return disassembler.apply(bin_path)
        except Exception:
            return None


def _load_forklift_symbols():
    repo_root = Path(__file__).resolve().parents[3]
    forklift_root = repo_root / "forklift"

    if not forklift_root.exists():
        return None, None

    added_path = False
    if str(forklift_root) not in sys.path:
        sys.path.insert(0, str(forklift_root))
        added_path = True

    try:
        from forklift.asm import Clang as ForkliftClang
        from forklift.utils import InferenceDataset
        return ForkliftClang, InferenceDataset
    except Exception:
        return None, None
    finally:
        if added_path and sys.path and sys.path[0] == str(forklift_root):
            sys.path.pop(0)


def _clang_asm_from_c(c_src, disassembler):
    with tempfile.TemporaryDirectory() as workdir:
        c_path = os.path.join(workdir, "task.c")
        bin_path = os.path.join(workdir, "task.o")

        with open(c_path, "w", encoding="utf-8") as f:
            f.write(c_src)

        result = subprocess.run(
            [_CLANG, *DEFAULT_CC_FLAGS, "-c", c_path, "-o", bin_path],
            capture_output=True,
            text=True,
            timeout=30,
        )

        if result.returncode != 0 or not os.path.exists(bin_path):
            return None

        try:
            return disassembler.apply(bin_path)
        except Exception:
            return None


def _forklift_gt_asm_from_row(row):
    ForkliftClang, InferenceDataset = _load_forklift_symbols()
    if ForkliftClang is None or InferenceDataset is None:
        return None

    sample = {
        "func_def": row.get("func_def", ""),
        "deps": row.get("real_deps") or "",
        "fname": row["fname"],
    }

    try:
        rows = list(InferenceDataset([sample], compilers_keys=["clang_x86_O3"]))
    except Exception:
        return None

    if not rows:
        return None

    asm = rows[0].get("asm") or {}
    targets = asm.get("target") or []
    codes = asm.get("code") or []

    try:
        idx = targets.index("real_clang_x86_O3")
    except ValueError:
        return None

    return codes[idx]


def _forklift_pred_asm_from_ll(ll_src, fname):
    ForkliftClang, _ = _load_forklift_symbols()
    if ForkliftClang is None:
        return None

    compiler = ForkliftClang(arch="x86", o="3")

    with tempfile.TemporaryDirectory() as workdir:
        ll_path = os.path.join(workdir, "task.ll")
        with open(ll_path, "w", encoding="utf-8") as f:
            f.write(ll_src)

        result = subprocess.run(
            [_CLANG, "-S", "-O3", "-x", "ir", ll_path, "-o", "/dev/stdout"],
            capture_output=True,
            text=True,
            timeout=30,
        )

        if result.returncode != 0:
            return None

        all_asm = result.stdout

    try:
        _, func_asm, _ = compiler._gas_get_func_asm_from_all_asm(all_asm=all_asm, fname=fname)
        return compiler._asm_replace_constants_with_literals(all_asm=all_asm, func_asm=func_asm)
    except Exception:
        return None


_psychec_root = Path(
    os.environ.get(
        "ECHO_PSYCHEC_ROOT",
        Path(__file__).resolve().parents[2] / "thirdparty" / "psychec",
    )
)
psychec_gen_path = str(_psychec_root / "psychecgen")
psychec_solver_path = str(_psychec_root / "psychecsolver-exe")


def infer_header(c_path: str) -> str:
    c_file = Path(c_path)

    if c_file.suffix != ".c":
        raise ValueError(f"Expected a .c file, got: {c_path}")

    header_path = c_file.with_suffix(".h")
    cstr_path = c_file.with_suffix(".cstr")

    subprocess.run(
        [psychec_gen_path, str(c_file), "-o", str(cstr_path)],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    subprocess.run(
        [psychec_solver_path, "-i", str(cstr_path), "-o", str(header_path)],
        check=True,
        timeout=3,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    return header_path.read_text(encoding="utf-8")


def _run_all_io_pairs(row, pred, is_forklift):
    io_pairs = row.get("real_io_pairs") or {}
    real_deps = row.get("real_deps") or ""
    dummy_funcs = io_pairs.get("dummy_funcs") or []
    inputs = io_pairs.get("input") or []
    outputs = io_pairs.get("output") or []
    io_limit = row.get("_io_limit")

    if io_limit is not None:
        dummy_funcs = dummy_funcs[:io_limit]
        inputs = inputs[:io_limit]
        outputs = outputs[:io_limit]

    if not dummy_funcs or not inputs or not outputs:
        return False

    wrappers = {}

    for dummy_funcs_src, inp, expected in zip(dummy_funcs, inputs, outputs):
        try:
            if dummy_funcs_src not in wrappers:
                if is_forklift:
                    if dummy_funcs_src is not None:
                        c_deps = real_deps + "\n" + dummy_funcs_src
                    else:
                        c_deps = real_deps

                    wrappers[dummy_funcs_src] = Wrapper(
                        c_deps=c_deps,
                        func_c_signature=row["func_head_types"].replace("extern", ""),
                        func_assembly=pred,
                        cpp_wrapper=row["real_exe_wrapper"],
                        assembler_backend=_ClangLLAssembler(),
                    )

                else:
                    pred_deps = pred

                    if row.get("_include_real_deps_for_c", False):
                        pred_deps = real_deps + "\n" + pred_deps

                    if dummy_funcs_src is not None:
                        c_deps = pred_deps + "\n" + dummy_funcs_src
                    else:
                        c_deps = pred_deps

                    wrappers[dummy_funcs_src] = Wrapper(
                        c_deps=c_deps,
                        func_c_signature=row["func_head_types"].replace("extern", ""),
                        func_assembly=None,
                        cpp_wrapper=row["real_exe_wrapper"],
                    )

            observed_output = wrappers[dummy_funcs_src](
                exebench_dict_to_dict(inp)
            )

            if not diff_io(
                observed_output=observed_output,
                expected_output=exebench_dict_to_dict(expected),
            ):
                return False

        except Exception as ex:
            print(f"IO ERR {row.get('task_name')}: {ex}", flush=True)
            return False

    return True


def worker(row):
    cc = Compiler()

    task_name = row["task_name"]
    decompile_dir = row.get("_decompile_dir", ".decompile")
    is_forklift = row.get("_is_forklift", False)
    needs_header = row.get("_needs_header", need_header)

    try:
        bin_path = f".binary/{task_name}.o"
        pred_paths = _prediction_paths(
            decompile_dir,
            task_name,
            "ll" if is_forklift else "c",
        )

        if not pred_paths:
            return None

        # --- assembly comparison ---
        if is_forklift:
            source_path = f".source/{task_name}.c"
            if not os.path.exists(source_path):
                source_path = f".c/{task_name}.c"
            with open(source_path, encoding="utf-8") as source_file:
                gt_src = source_file.read()

            gt_asm = _clang_asm_from_c(gt_src, cc.disassembler)
            use_forklift_style_asm = False

            if gt_asm is None:
                gt_asm = _forklift_gt_asm_from_row(row)
                use_forklift_style_asm = gt_asm is not None

            if gt_asm is None:
                print(f"ERR {task_name} clang compile failed", flush=True)
                return None

        else:
            gt_asm = cc.disassembler.apply(bin_path)

        best_dist = None

        for pred_path in pred_paths:
            with open(pred_path, "r", encoding="utf-8") as f:
                pred = f.read()

            if is_forklift:
                if use_forklift_style_asm:
                    asm = _forklift_pred_asm_from_ll(pred, row["fname"])
                else:
                    asm = _clang_asm_from_ll(pred, cc.disassembler)

                if asm is None:
                    continue

            else:
                if needs_header:
                    header = infer_header(pred_path)
                    pred = header + "\n" + pred

                attempts = [
                    cc.apply(pred, candidate)
                    for candidate in prediction_configs(pred, config)
                ]
                attempts = [candidate for candidate in attempts if candidate is not None]
                asm = min(attempts, key=lambda candidate: edit_dist(gt_asm, candidate)) if attempts else None

                if asm is None:
                    continue

            dist = edit_dist(gt_asm, asm)
            best_dist = dist if best_dist is None else min(best_dist, dist)

            if dist == 0:
                res = (task_name, dist, True, True)
                print(res, flush=True)
                return res

            if _run_all_io_pairs(row, pred, is_forklift):
                res = (task_name, dist, True, False)
                print(res, flush=True)
                return res

        if best_dist is None:
            print(f"ERR {task_name} compile failed", flush=True)
            return None

        res = (task_name, best_dist, False, False)
        print(res, flush=True)
        return res

    except Exception as e:
        print("ERR", task_name, e, flush=True)
        return None


def run_parallel(data):
    """
    Safer multiprocessing:
    - use spawn instead of fork
    - limit worker count
    - collect results incrementally
    """
    ctx = get_context("spawn")

    results = []

    with ctx.Pool(processes=NUM_WORKERS, maxtasksperchild=1) as pool:
        for i, result in enumerate(pool.imap_unordered(worker, data, chunksize=1), start=1):
            print(f"[progress] {i}/{len(data)} done", flush=True)
            results.append(result)

    return results


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-m",
        "--model",
        default="echo",
        help="Model name: 'echo' -> .decompile/, 'slade' -> .decompile_slade/, etc.",
    )
    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=NUM_WORKERS,
        help="Number of worker processes. Default: env NUM_WORKERS or 4.",
    )

    args = parser.parse_args()

    NUM_WORKERS = args.jobs

    decompile_dir = ".decompile" if args.model == "echo" else f".decompile_{args.model}"

    with open("data.json", encoding="utf-8") as f:
        data = json.load(f)

    is_forklift = args.model.startswith("forklift")
    is_slade = args.model == "slade"

    for row in data:
        row["_decompile_dir"] = decompile_dir
        row["_is_forklift"] = is_forklift
        row["_needs_header"] = need_header and not is_slade
        row["_include_real_deps_for_c"] = is_slade
        row["_io_limit"] = 10 if is_slade else None

    print(f"[config] DEFAULT_CC      = {DEFAULT_CC}")
    print(f"[config] resolved gcc    = {gcc}")
    print(f"[config] DEFAULT_CC_FLAG = {DEFAULT_CC_FLAG}")
    print(f"[config] parsed flags    = {DEFAULT_CC_FLAGS}")
    print(f"[config] DEFAULT_CLANG   = {_CLANG}")
    print(f"[config] workers         = {NUM_WORKERS}")

    results = run_parallel(data)

    valid_tasks = []
    matches = []
    dists = []

    for r in results:
        if r is None:
            continue

        task_name, dist, valid, match = r

        dists.append(dist)

        if valid:
            valid_tasks.append(task_name)

        if match:
            matches.append(task_name)

        print([task_name, dist, valid])

    print(
        f"\n[exebench/{args.model}] Evaluated {len(dists)}/{len(data)} tasks "
        f"({len(data) - len(dists)} missing from {decompile_dir}/)"
    )

    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))
