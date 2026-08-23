"""
eval.py for the Synthesis benchmark.

Metrics reported (over full benchmark size as denominator):
  exe ratio   -- functional correctness (exact assembly match OR passes IO test)
  match ratio -- exact assembly match (edit dist == 0)
  avg dist    -- average normalised edit distance (over evaluated predictions)

IO test (SLaDe-style):
  Compile both the reference C and the prediction as shared libraries.
  For each IO pair, call the reference to get TRUE expected outputs,
  then call the prediction with the same inputs and compare outputs
  using math.isclose for floats and == for integers/booleans.

Binaries are in '.binary/' per gen_binary.py convention.
"""

import os
import re
import glob
import json
import ctypes
import math
import shlex
import shutil
import subprocess
import tempfile
from multiprocessing import Process, Queue, cpu_count
from concurrent.futures import ProcessPoolExecutor, as_completed

from tqdm import tqdm

from echo.compiler import Compiler
from echo.utils import edit_dist
from echo.configs import Config, prediction_configs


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

_GCC = (
    DEFAULT_CC
    if os.path.exists(DEFAULT_CC)
    else shutil.which(DEFAULT_CC) or shutil.which("gcc-12") or shutil.which("gcc") or "gcc"
)

_CLANG = os.environ.get("DEFAULT_CLANG", "clang")

MAX_IO_TESTS = 10
IO_TEST_TIMEOUT = float(os.environ.get("ECHO_IO_TEST_TIMEOUT", "10"))


def _prediction_paths(decompile_dir, fname, ext):
    primary = os.path.join(decompile_dir, f"{fname}.{ext}")
    paths = []
    if os.path.exists(primary):
        paths.append(primary)
    paths.extend(sorted(glob.glob(os.path.join(decompile_dir, f"{fname}.hyp*.{ext}"))))
    return paths


# ---------------------------------------------------------------------------
# Forklift helpers — Clang-based compilation for .ll predictions
# ---------------------------------------------------------------------------

def _clang_asm_from_ll(ll_src, disassembler):
    """Compile LLVM IR → .o with clang DEFAULT_CC_FLAG → disassemble. Returns asm str or None."""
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

        try:
            return disassembler.apply(bin_path)
        except Exception:
            return None


def _clang_asm_from_c(c_src, disassembler):
    """Compile C → .o with clang DEFAULT_CC_FLAG → disassemble."""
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

        try:
            return disassembler.apply(bin_path)
        except Exception:
            return None


def _compile_so_ll(ll_src, name, tmpdir):
    """Compile LLVM IR as a shared library with clang. Returns path to .so or None."""
    path_ll = os.path.join(tmpdir, f"{name}.ll")
    path_so = os.path.join(tmpdir, f"{name}.so")

    with open(path_ll, "w") as f:
        f.write(ll_src)

    r = subprocess.run(
        [_CLANG, "-O0", "-shared", "-fPIC", "-o", path_so, path_ll, "-lm"],
        capture_output=True,
        timeout=30,
    )

    return path_so if r.returncode == 0 else None


# ---------------------------------------------------------------------------
# Signature parser
# ---------------------------------------------------------------------------

def _parse_signature(sig):
    """
    Parse a C function signature such as:
        'void add(int *list, int val, int n)'
        'float mean(float *arr, int n)'

    Returns (ret_type: str, fname: str, params: list[(type_str, name)]).
    """
    sig = sig.strip().rstrip(";")
    m = re.match(r"^(.*?)\s+(\w+)\s*\((.+)\)\s*$", sig)
    if not m:
        raise ValueError(f"Cannot parse signature: {sig!r}")

    ret_type = m.group(1).strip()
    fname = m.group(2)
    params_raw = m.group(3)

    params = []
    for p in params_raw.split(","):
        p = p.strip()
        if not p:
            continue
        parts = p.split()
        raw_name = parts[-1]
        name = raw_name.lstrip("*")
        stars = raw_name[: len(raw_name) - len(name)]
        type_str = (" ".join(parts[:-1]) + stars).strip()
        params.append((type_str, name))

    return ret_type, fname, params


def _base_type(type_str):
    return type_str.replace("*", "").strip()


def _is_pointer(type_str):
    return "*" in type_str


def _is_float_type(type_str):
    return _base_type(type_str) in ("float", "double")


# ---------------------------------------------------------------------------
# ctypes helpers
# ---------------------------------------------------------------------------

_CTYPES_MAP = {
    "int": ctypes.c_int,
    "float": ctypes.c_float,
    "double": ctypes.c_double,
    "char": ctypes.c_int8,
    "bool": ctypes.c_bool,
    "_Bool": ctypes.c_bool,
}


def _to_ctype(type_str):
    return _CTYPES_MAP.get(_base_type(type_str))


def _compile_so(src, name, tmpdir):
    """Compile src as a shared library. Returns path to .so or None on error."""
    path_c = os.path.join(tmpdir, f"{name}.c")
    path_so = os.path.join(tmpdir, f"{name}.so")

    with open(path_c, "w") as f:
        f.write(src)

    r = subprocess.run(
        [_GCC, "-O0", "-shared", "-fPIC", "-o", path_so, path_c, "-lm"],
        capture_output=True,
        timeout=30,
    )

    return path_so if r.returncode == 0 else None


def _infer_scalars(params, inputs):
    """
    Fill missing scalar params by pairing each with the next input array in order.
    """
    result = dict(inputs)
    available = [
        aname for atype, aname in params
        if _is_pointer(atype) and aname in result and isinstance(result[aname], list)
    ]
    arr_idx = 0

    for ptype, pname in params:
        if pname not in result and not _is_pointer(ptype):
            if arr_idx < len(available):
                result[pname] = len(result[available[arr_idx]])
                arr_idx += 1

    return result


def _call_fn(lib, fname, ret_type, params, inputs, out_hints):
    """
    Call lib.fname with the given inputs.
    """
    try:
        func = getattr(lib, fname)
    except AttributeError:
        return None, None

    ct_ret = _to_ctype(ret_type) if ret_type not in ("void", "") else None
    func.restype = ct_ret

    all_inputs = _infer_scalars(params, inputs)

    args = []
    tracked = {}

    for ptype, pname in params:
        ct = _to_ctype(ptype)

        if ct is None:
            return None, None

        if _is_pointer(ptype):
            if pname in all_inputs and isinstance(all_inputs[pname], list):
                val = all_inputs[pname]
                buf_size = max(len(val), out_hints.get(pname, len(val)))
                arr = (ct * buf_size)()

                for i, v in enumerate(val):
                    arr[i] = ct(v).value

                args.append(arr)

                if pname in out_hints:
                    tracked[pname] = (arr, buf_size)

            elif pname in out_hints:
                size = out_hints[pname]
                arr = (ct * size)()
                args.append(arr)
                tracked[pname] = (arr, size)

            else:
                return None, None

        else:
            val = all_inputs.get(pname, 0)
            args.append(ct(val))

    try:
        func.argtypes = [type(a) for a in args]
        ret = func(*args)
    except Exception:
        return None, None

    result_outputs = {pname: list(arr[:size]) for pname, (arr, size) in tracked.items()}

    if ct_ret is not None:
        result_outputs["returnv"] = ret

    return ret, result_outputs


def _values_close(a, b, is_float):
    if is_float:
        fa, fb = float(a), float(b)

        if math.isnan(fa) and math.isnan(fb):
            return True

        return math.isclose(fa, fb, rel_tol=1e-4, abs_tol=1e-4)

    return a == b


def _outputs_match(expected, actual, params, ret_type):
    for key, exp_val in expected.items():
        act_val = actual.get(key)

        if act_val is None:
            return False

        is_float = _is_float_type(
            ret_type if key == "returnv"
            else next((pt for pt, pn in params if pn == key), "int")
        )

        if isinstance(exp_val, list):
            if len(exp_val) != len(act_val):
                return False

            if not all(_values_close(e, a, is_float) for e, a in zip(exp_val, act_val)):
                return False

        else:
            if not _values_close(exp_val, act_val, is_float):
                return False

    return True


# ---------------------------------------------------------------------------
# IO test entry point
# ---------------------------------------------------------------------------

def run_io_test(pred_src, ref_src, fun_head_types, real_deps, io_pairs, pred_is_ll=False):
    """
    Returns True if every tested pair passes.
    Returns False on compile failure, runtime error, or any mismatch.
    Returns False if no pairs could be evaluated.
    """
    try:
        ret_type, fname, params = _parse_signature(fun_head_types)
    except ValueError:
        return False

    with tempfile.TemporaryDirectory() as tmpdir:
        prefix = (real_deps.rstrip() + "\n") if real_deps and real_deps.strip() else ""
        header = "#include <math.h>\n#include <stdbool.h>\n#include <string.h>\n"

        ref_so = _compile_so(prefix + header + ref_src, "ref", tmpdir)

        if pred_is_ll:
            pred_so = _compile_so_ll(pred_src, "pred", tmpdir)
        else:
            pred_so = _compile_so(prefix + header + pred_src, "pred", tmpdir)

        if not ref_so or not pred_so:
            return False

        ref_lib = ctypes.CDLL(ref_so)
        pred_lib = ctypes.CDLL(pred_so)

        any_test = False

        for pair in io_pairs[:MAX_IO_TESTS]:
            inputs = pair.get("inputs", {})
            json_out = pair.get("outputs", {})

            out_hints = {}

            for ptype, pname in params:
                if not _is_pointer(ptype):
                    continue

                if pname in inputs and isinstance(inputs[pname], list):
                    if pname in json_out:
                        out_size = (
                            len(json_out[pname])
                            if isinstance(json_out[pname], list)
                            else len(inputs[pname])
                        )
                        out_hints[pname] = max(len(inputs[pname]), out_size)

                elif pname in json_out and isinstance(json_out[pname], list):
                    out_hints[pname] = len(json_out[pname])

                elif pname in inputs and not isinstance(inputs[pname], list):
                    if pname in json_out and isinstance(json_out[pname], list):
                        out_hints[pname] = len(json_out[pname])

            _, expected = _call_fn(ref_lib, fname, ret_type, params, inputs, out_hints)
            if expected is None:
                continue

            _, actual = _call_fn(pred_lib, fname, ret_type, params, inputs, out_hints)
            if actual is None:
                return False

            if not _outputs_match(expected, actual, params, ret_type):
                return False

            any_test = True

        return any_test


# ---------------------------------------------------------------------------
# Subprocess-isolated wrapper
# ---------------------------------------------------------------------------

def _io_test_worker(q, pred_src, ref_src, fun_head_types, real_deps, io_pairs, pred_is_ll=False):
    try:
        result = run_io_test(
            pred_src,
            ref_src,
            fun_head_types,
            real_deps,
            io_pairs,
            pred_is_ll=pred_is_ll,
        )
        q.put(result)
    except Exception:
        q.put(False)


def _run_io_test_safe(
    pred_src,
    ref_src,
    fun_head_types,
    real_deps,
    io_pairs,
    timeout=IO_TEST_TIMEOUT,
    pred_is_ll=False,
):
    q = Queue()
    p = Process(
        target=_io_test_worker,
        args=(q, pred_src, ref_src, fun_head_types, real_deps, io_pairs),
        kwargs={"pred_is_ll": pred_is_ll},
    )
    p.start()
    p.join(timeout)

    if p.exitcode == 0:
        p.close()
        return q.get_nowait()

    if p.is_alive():
        p.terminate()
        p.join()

    p.close()
    return False


# ---------------------------------------------------------------------------
# Parallel worker for one task
# ---------------------------------------------------------------------------

def _eval_one(args):
    fname, entry, decompile_dir, is_forklift = args

    cc = Compiler()
    bin_path = f".binary/{fname}.o"
    pred_paths = _prediction_paths(decompile_dir, fname, "ll" if is_forklift else "c")

    if not pred_paths:
        return {
            "fname": fname,
            "status": "missing",
            "dist": None,
            "match": False,
            "valid": False,
            "msg": f"missing from {decompile_dir}",
        }

    try:
        if is_forklift:
            source_path = f".source/{fname}.c"
            if not os.path.exists(source_path):
                source_path = f".c/{fname}.c"
            with open(source_path, encoding="utf-8") as source_file:
                gt_src = source_file.read()
            gt_asm = _clang_asm_from_c(gt_src, cc.disassembler)

            if gt_asm is None:
                return {
                    "fname": fname,
                    "status": "compile_error",
                    "dist": None,
                    "match": False,
                    "valid": False,
                    "msg": "ground truth clang compile failed",
                }

        else:
            gt_asm = cc.disassembler.apply(bin_path)

    except Exception as e:
        return {
            "fname": fname,
            "status": "asm_error",
            "dist": None,
            "match": False,
            "valid": False,
            "msg": str(e),
        }

    best_dist = None
    best_valid = False
    best_match = False

    for pred_path in pred_paths:
        try:
            with open(pred_path) as f:
                pred = f.read()
        except Exception as e:
            return {
                "fname": fname,
                "status": "read_error",
                "dist": None,
                "match": False,
                "valid": False,
                "msg": f"read pred failed: {e}",
            }

        try:
            if is_forklift:
                asm = _clang_asm_from_ll(pred, cc.disassembler)
            else:
                attempts = [
                    cc.apply(pred, candidate)
                    for candidate in prediction_configs(pred, config)
                ]
                attempts = [candidate for candidate in attempts if candidate is not None]
                asm = min(attempts, key=lambda candidate: edit_dist(gt_asm, candidate)) if attempts else None
        except Exception:
            asm = None

        if asm is None:
            continue

        try:
            dist = edit_dist(gt_asm, asm)
        except Exception as e:
            return {
                "fname": fname,
                "status": "dist_error",
                "dist": None,
                "match": False,
                "valid": False,
                "msg": str(e),
            }

        best_dist = dist if best_dist is None else min(best_dist, dist)

        if dist == 0:
            best_match = True
            best_valid = True
            break

        if "real_io_pairs" in entry and "ref.c" in entry:
            try:
                valid = _run_io_test_safe(
                    pred_src=pred,
                    ref_src=entry["ref.c"],
                    fun_head_types=entry["fun_head_types"],
                    real_deps=entry.get("real_deps", ""),
                    io_pairs=entry["real_io_pairs"],
                    pred_is_ll=is_forklift,
                )
            except Exception:
                valid = False

            if valid:
                best_valid = True
                break

    if best_dist is None:
        return {
            "fname": fname,
            "status": "compile_error",
            "dist": None,
            "match": False,
            "valid": False,
            "msg": "prediction compile failed",
        }

    return {
        "fname": fname,
        "status": "ok",
        "dist": best_dist,
        "match": best_match,
        "valid": best_valid,
        "msg": "",
    }


# ---------------------------------------------------------------------------
# Main evaluation loop
# ---------------------------------------------------------------------------

if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-m",
        "--model",
        default="echo",
        help="Model name: 'echo' → .decompile/, 'slade' → .decompile_slade/, etc.",
    )
    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=min(32, max(1, cpu_count() - 1)),
        help="Number of parallel workers (default: min(32, CPU count - 1))",
    )
    args = parser.parse_args()

    os.chdir(os.path.dirname(os.path.abspath(__file__)))

    decompile_dir = ".decompile" if args.model == "echo" else f".decompile_{args.model}"

    with open("data.json") as f:
        data = json.load(f)

    valid_tasks = []
    matches = []
    dists = []

    is_forklift = args.model.startswith("forklift")

    print(f"[config] DEFAULT_CC      = {DEFAULT_CC}")
    print(f"[config] resolved gcc    = {_GCC}")
    print(f"[config] DEFAULT_CC_FLAG = {DEFAULT_CC_FLAG}")
    print(f"[config] parsed flags    = {DEFAULT_CC_FLAGS}")
    print(f"[config] DEFAULT_CLANG   = {_CLANG}")
    print(f"[config] workers         = {args.jobs}")
    print(
        "[config] compiler timeout = "
        f"{float(os.environ.get('ECHO_COMPILER_TIMEOUT', '10')):.1f}s"
    )
    print(f"[config] IO timeout      = {IO_TEST_TIMEOUT:.1f}s")

    jobs = []
    for fname, entry in data.items():
        jobs.append((fname, entry, decompile_dir, is_forklift))

    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        futures = [executor.submit(_eval_one, job) for job in jobs]

        for future in tqdm(as_completed(futures), total=len(futures), desc="Evaluating"):
            result = future.result()
            fname = result["fname"]

            if result["status"] == "missing":
                continue

            if result["status"] != "ok":
                tqdm.write(f"ERR {fname} {result['status']}: {result['msg']}")
                continue

            dist = result["dist"]
            dists.append(dist)

            if result["match"]:
                matches.append(fname)

            if result["valid"]:
                valid_tasks.append(fname)


    total = len(data)
    n_eval = len(dists)

    print(
        f"\n[synthesis/{args.model}] Evaluated {n_eval}/{total} tasks "
        f"({total - n_eval} missing from {decompile_dir}/)"
    )
    print("exe ratio    : %.4f" % (len(valid_tasks) / total))
    print("match ratio  : %.4f" % (len(matches) / total))
    print("avg dist     : %.4f" % (sum(dists) / n_eval if n_eval else float("nan")))
