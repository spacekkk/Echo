import os
import json
import glob
import shlex
import shutil
import tempfile
import subprocess
from multiprocessing import Pool, cpu_count

from echo.disassembler import DisAssembler
from echo.compiler import Compiler
from echo.configs import Config, prediction_configs
from echo.utils import edit_dist


# ---------------------------------------------------------------------------
# Environment-based compiler config
# ---------------------------------------------------------------------------

def get_bool_env(name, default=False):
    value = os.environ.get(name)
    if value is None:
        return default
    return value.strip().lower() in ("1", "true", "yes", "y", "on")


DEFAULT_CC = os.environ["DEFAULT_CC"]
DEFAULT_CC_FLAG = os.environ["DEFAULT_CC_FLAG"]
DEFAULT_CC_FLAGS = shlex.split(DEFAULT_CC_FLAG)

# Used by echo Compiler.apply(...)
config = Config(
    compiler=DEFAULT_CC,
    flags=DEFAULT_CC_FLAGS,
)

# Used by direct subprocess compilation for functional tests.
# If DEFAULT_CC is an absolute/relative path and exists, use it directly.
# Otherwise resolve it from PATH.
if os.path.exists(DEFAULT_CC):
    gcc = DEFAULT_CC
else:
    gcc = shutil.which(DEFAULT_CC) or shutil.which("gcc-12") or shutil.which("gcc") or "gcc"

_CLANG = os.environ.get("DEFAULT_CLANG", "clang")

# Turn this on for llm4dec / slade
need_header = get_bool_env("NEED_HEADER", default=False)


def _prediction_paths(decompile_dir, task_name, ext):
    primary = os.path.join(decompile_dir, f"{task_name}.{ext}")
    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(glob.glob(os.path.join(decompile_dir, f"{task_name}.hyp*.{ext}")))
    )

    return paths


# ---------------------------------------------------------------------------
# Forklift helpers — Clang-based compilation for .ll predictions
# ---------------------------------------------------------------------------

def _clang_asm_from_ll(ll_src, disassembler):
    """Compile LLVM IR -> .o with clang DEFAULT_CC_FLAG -> disassemble. Returns asm str or None."""
    with tempfile.TemporaryDirectory() as workdir:
        ll_path = os.path.join(workdir, "task.ll")
        bin_path = os.path.join(workdir, "task.o")

        with open(ll_path, "w") as f:
            f.write(ll_src)

        subprocess.run(
            [_CLANG, *DEFAULT_CC_FLAGS, "-c", ll_path, "-o", bin_path],
            capture_output=True,
            timeout=30,
        )

        if not os.path.exists(bin_path):
            return None

        return disassembler.apply(bin_path)


def _clang_asm_from_c(c_src, disassembler):
    """Compile C -> .o with clang DEFAULT_CC_FLAG -> disassemble."""
    with tempfile.TemporaryDirectory() as workdir:
        c_path = os.path.join(workdir, "task.c")
        bin_path = os.path.join(workdir, "task.o")

        with open(c_path, "w") as f:
            f.write(c_src)

        subprocess.run(
            [_CLANG, *DEFAULT_CC_FLAGS, "-c", c_path, "-o", bin_path],
            capture_output=True,
            timeout=30,
        )

        if not os.path.exists(bin_path):
            return None

        return disassembler.apply(bin_path)


# ---------------------------------------------------------------------------
# Worker
# ---------------------------------------------------------------------------

def worker(item):
    cc = Compiler()

    task_name = item["task_name"]
    test = item["test"]
    decompile_dir = item.get("_decompile_dir", ".decompile")
    is_forklift = item.get("_is_forklift", False)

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

        if gt_asm is None:
            return None
    else:
        gt_asm = cc.disassembler.apply(bin_path)

    best_dist = None
    best_match = False
    best_valid = False

    exe_path = f".eval/{task_name}"

    for hyp_idx, pred_path in enumerate(pred_paths):
        with open(pred_path, "r") as f:
            pred = f.read()

        if is_forklift:
            asm = _clang_asm_from_ll(pred, cc.disassembler)

            if asm is None:
                continue
        else:
            pred_for_compile = item["func_dep"] + "\n" + pred if need_header else pred
            attempts = [
                cc.apply(pred_for_compile, candidate)
                for candidate in prediction_configs(pred, config)
            ]
            attempts = [candidate for candidate in attempts if candidate is not None]
            asm = min(attempts, key=lambda candidate: edit_dist(gt_asm, candidate)) if attempts else None

            if asm is None:
                continue

        dist = edit_dist(gt_asm, asm)
        best_dist = dist if best_dist is None else min(best_dist, dist)

        if dist == 0:
            best_match = True
            best_valid = True
            break

        # --- IO functional test ---
        if is_forklift:
            # clang can compile .c test harness + .ll prediction together
            test_c_path = f".eval/{task_name}_test_{hyp_idx}.c"
            hyp_exe_path = f"{exe_path}_{hyp_idx}"

            with open(test_c_path, "w") as f:
                f.write(test)

            try:
                subprocess.run(
                    [_CLANG, "-O0", test_c_path, pred_path, "-o", hyp_exe_path, "-lm"],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    timeout=30,
                )
                subprocess.run(
                    [hyp_exe_path],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    timeout=5,
                )
                best_valid = True
                break
            except Exception:
                pass

        else:
            test_c_path = f".eval/{task_name}_{hyp_idx}.c"
            hyp_exe_path = f"{exe_path}_{hyp_idx}"

            with open(test_c_path, "w") as f:
                f.write(pred_for_compile + "\n" + test)

            try:
                subprocess.run(
                    [gcc, *DEFAULT_CC_FLAGS, test_c_path, "-o", hyp_exe_path, "-lm"],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    timeout=30,
                )
                subprocess.run(
                    [hyp_exe_path],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    timeout=5,
                )
                best_valid = True
                break
            except Exception:
                pass

    if best_dist is None:
        return None

    return task_name, best_dist, best_match, best_valid


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-m",
        "--model",
        default="echo",
        help="Model name: 'echo' -> .decompile/, 'slade' -> .decompile_slade/, etc.",
    )
    args = parser.parse_args()

    decompile_dir = ".decompile" if args.model == "echo" else f".decompile_{args.model}"
    is_forklift = args.model.startswith("forklift")

    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".eval", exist_ok=True)

    for item in data:
        item["_decompile_dir"] = decompile_dir
        item["_is_forklift"] = is_forklift

    print(f"[config] DEFAULT_CC      = {DEFAULT_CC}")
    print(f"[config] resolved gcc    = {gcc}")
    print(f"[config] DEFAULT_CC_FLAG = {DEFAULT_CC_FLAG}")
    print(f"[config] parsed flags    = {DEFAULT_CC_FLAGS}")
    print(f"[config] DEFAULT_CLANG   = {_CLANG}")
    print(f"[config] NEED_HEADER     = {need_header}")

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

    results = [r for r in results if r is not None]

    total = len(data)
    dists = [r[1] for r in results]
    matches = [r for r in results if r[2]]
    valids = [r for r in results if r[3]]

    print(
        f"\n[human_eval/{args.model}] Evaluated {len(results)}/{total} tasks "
        f"({total - len(results)} missing from {decompile_dir}/)"
    )
    print("exe ratio    : %.4f" % (len(valids) / total))
    print("match ratio  : %.4f" % (len(matches) / total))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))
