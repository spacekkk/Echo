import os
import re
import sys
import glob
import json
import gzip
import ctypes
import math
import tempfile
import subprocess
from multiprocessing import cpu_count
from concurrent.futures import ProcessPoolExecutor, as_completed

from tqdm import tqdm


DECOMPILE_DIR = ".c"
MAX_IO_TESTS = 10


# ---------------------------------------------------------------------------
# Signature parser
# ---------------------------------------------------------------------------

def _parse_signature(sig):
    """
    Parse a C function signature such as:
        'void add(int *list, int val, int n)'
        'float mean(float *arr, int n)'

    Returns:
        ret_type: str
        fname: str
        params: list[(type_str, name)]
    """
    sig = sig.strip().rstrip(";")
    m = re.match(r"^(.*?)\s+(\w+)\s*\((.*)\)\s*$", sig)
    if not m:
        raise ValueError(f"Cannot parse signature: {sig!r}")

    ret_type = m.group(1).strip()
    fname = m.group(2).strip()
    params_raw = m.group(3).strip()

    params = []

    if params_raw in ("", "void"):
        return ret_type, fname, params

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


# ---------------------------------------------------------------------------
# Prediction paths
# ---------------------------------------------------------------------------

def _prediction_paths(fname):
    primary = os.path.join(DECOMPILE_DIR, f"{fname}.c")
    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(glob.glob(os.path.join(DECOMPILE_DIR, f"{fname}.hyp*.c")))
    )

    return paths


# ---------------------------------------------------------------------------
# Debug / subprocess helpers
# ---------------------------------------------------------------------------

def debug(fname, msg):
    print(f"[debug/{fname}] {msg}", flush=True)


def run_cmd(cmd, cwd, timeout, fname, step):
    try:
        res = subprocess.run(
            cmd,
            cwd=cwd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=timeout,
        )
    except subprocess.TimeoutExpired as e:
        debug(fname, f"{step} timeout: {e}")
        return False

    if res.returncode != 0:
        debug(fname, f"{step} failed")
        debug(fname, f"cmd = {' '.join(cmd)}")
        debug(fname, f"returncode = {res.returncode}")

        if res.stdout:
            debug(fname, f"stdout:\n{res.stdout}")

        if res.stderr:
            debug(fname, f"stderr:\n{res.stderr}")

        return False

    return True


# ---------------------------------------------------------------------------
# Coverage JSON parser
# ---------------------------------------------------------------------------

def _line_in_ranges(line_no, ranges):
    return any(start <= line_no <= end for start, end in ranges)


def _extract_function_coverage_from_gcov_json(gcov_json_path, target_func, fname):
    """
    Only count pred.c::<target_func>.
    """
    try:
        with gzip.open(gcov_json_path, "rt") as f:
            data = json.load(f)
    except Exception as e:
        debug(fname, f"failed to read gcov json: {e}")
        return None

    for file_entry in data.get("files", []):
        file_name = os.path.basename(file_entry.get("file", ""))

        if file_name != "pred.c":
            continue

        funcs = file_entry.get("functions", [])
        lines = file_entry.get("lines", [])

        func_ranges = []
        func_blocks = None
        func_blocks_executed = None

        for fn in funcs:
            name = fn.get("name") or fn.get("demangled_name")

            if name != target_func:
                continue

            start = fn.get("start_line")
            end = fn.get("end_line")

            if start is not None and end is not None:
                func_ranges.append((start, end))

            func_blocks = fn.get("blocks")
            func_blocks_executed = fn.get("blocks_executed")

        if not func_ranges:
            debug(fname, f"{target_func} range not found in pred.c")
            return None

        line_total = 0
        line_covered = 0

        branch_total = 0
        branch_covered = 0

        for line in lines:
            line_no = line.get("line_number")
            count = line.get("count")

            if line_no is None:
                continue

            if not _line_in_ranges(line_no, func_ranges):
                continue

            if count is not None:
                line_total += 1
                if count > 0:
                    line_covered += 1

            for br in line.get("branches", []):
                branch_total += 1
                if br.get("count", 0) > 0:
                    branch_covered += 1

        line_cov = None
        branch_cov = None
        block_cov = None

        if line_total > 0:
            line_cov = line_covered / line_total

        if branch_total > 0:
            branch_cov = branch_covered / branch_total

        if func_blocks is not None and func_blocks > 0:
            block_cov = func_blocks_executed / func_blocks

        return {
            "line_cov": line_cov,
            "branch_cov": branch_cov,
            "block_cov": block_cov,

            "line_total": line_total,
            "branch_total": branch_total,
            "blocks": func_blocks,

            "line_covered": line_covered,
            "branch_covered": branch_covered,
            "blocks_executed": func_blocks_executed,
        }

    debug(fname, "pred.c not found in gcov json")
    return None


# ---------------------------------------------------------------------------
# Child runner code
# ---------------------------------------------------------------------------

_CHILD_RUNNER = r'''
import sys
import json
import ctypes
import math

_CTYPES_MAP = {
    "int": ctypes.c_int,
    "float": ctypes.c_float,
    "double": ctypes.c_double,
    "char": ctypes.c_int8,
    "bool": ctypes.c_bool,
    "_Bool": ctypes.c_bool,
}

def base_type(type_str):
    return type_str.replace("*", "").strip()

def is_pointer(type_str):
    return "*" in type_str

def to_ctype(type_str):
    return _CTYPES_MAP.get(base_type(type_str))

def infer_scalars(params, inputs):
    result = dict(inputs)

    available = [
        aname for atype, aname in params
        if is_pointer(atype) and aname in result and isinstance(result[aname], list)
    ]

    arr_idx = 0

    for ptype, pname in params:
        if pname not in result and not is_pointer(ptype):
            if arr_idx < len(available):
                result[pname] = len(result[available[arr_idx]])
                arr_idx += 1

    return result

def call_fn(lib, fname, ret_type, params, inputs, out_hints):
    func = getattr(lib, fname)

    ct_ret = to_ctype(ret_type) if ret_type not in ("void", "") else None
    func.restype = ct_ret

    all_inputs = infer_scalars(params, inputs)

    args = []
    keepalive = []

    for ptype, pname in params:
        ct = to_ctype(ptype)
        if ct is None:
            raise RuntimeError("unsupported ctype: " + ptype)

        if is_pointer(ptype):
            if pname in all_inputs and isinstance(all_inputs[pname], list):
                val = all_inputs[pname]
                buf_size = max(len(val), out_hints.get(pname, len(val)))
                arr = (ct * buf_size)()

                for i, v in enumerate(val):
                    arr[i] = ct(v).value

                args.append(arr)
                keepalive.append(arr)

            elif pname in out_hints:
                size = out_hints[pname]
                arr = (ct * size)()
                args.append(arr)
                keepalive.append(arr)

            else:
                raise RuntimeError("missing pointer arg: " + pname)

        else:
            val = all_inputs.get(pname, 0)
            args.append(ct(val))

    func.argtypes = [type(a) for a in args]
    func(*args)

def main():
    so_path = sys.argv[1]
    payload_path = sys.argv[2]

    with open(payload_path) as f:
        payload = json.load(f)

    fname = payload["fname"]
    ret_type = payload["ret_type"]
    params = payload["params"]
    io_pairs = payload["io_pairs"]
    max_tests = payload["max_tests"]

    lib = ctypes.CDLL(so_path)

    any_test = False

    for pair in io_pairs[:max_tests]:
        inputs = pair.get("inputs", {})
        outputs = pair.get("outputs", {})

        out_hints = {}

        for ptype, pname in params:
            if not is_pointer(ptype):
                continue

            if pname in inputs and isinstance(inputs[pname], list):
                if pname in outputs:
                    if isinstance(outputs[pname], list):
                        out_size = len(outputs[pname])
                    else:
                        out_size = len(inputs[pname])

                    out_hints[pname] = max(len(inputs[pname]), out_size)

            elif pname in outputs and isinstance(outputs[pname], list):
                out_hints[pname] = len(outputs[pname])

            elif pname in inputs and not isinstance(inputs[pname], list):
                if pname in outputs and isinstance(outputs[pname], list):
                    out_hints[pname] = len(outputs[pname])

        call_fn(lib, fname, ret_type, params, inputs, out_hints)
        any_test = True

    if not any_test:
        sys.exit(2)

if __name__ == "__main__":
    main()
'''


# ---------------------------------------------------------------------------
# Compile, run IO pairs, collect coverage
# ---------------------------------------------------------------------------

def _coverage_one_prediction(pred_src, entry, fname, hyp_idx):
    try:
        ret_type, target_func, params = _parse_signature(entry["fun_head_types"])
    except Exception as e:
        debug(fname, f"signature parse failed: {e}")
        return None

    real_deps = entry.get("real_deps", "")
    io_pairs = entry.get("real_io_pairs", [])

    if not io_pairs:
        debug(fname, "no real_io_pairs")
        return None

    with tempfile.TemporaryDirectory() as workdir:
        pred_c = os.path.join(workdir, "pred.c")
        pred_so = os.path.join(workdir, "pred.so")
        payload_json = os.path.join(workdir, "payload.json")
        runner_py = os.path.join(workdir, "runner.py")

        header = "#include <math.h>\n#include <stdbool.h>\n#include <string.h>\n"
        prefix = (real_deps.rstrip() + "\n") if real_deps and real_deps.strip() else ""

        with open(pred_c, "w") as f:
            f.write(prefix)
            f.write(header)
            f.write(pred_src)

        payload = {
            "fname": target_func,
            "ret_type": ret_type,
            "params": params,
            "io_pairs": io_pairs,
            "max_tests": MAX_IO_TESTS,
        }

        with open(payload_json, "w") as f:
            json.dump(payload, f)

        with open(runner_py, "w") as f:
            f.write(_CHILD_RUNNER)

        ok = run_cmd(
            [
                "gcc",
                "-O0",
                "-fprofile-arcs",
                "-ftest-coverage",
                "-shared",
                "-fPIC",
                "-o",
                pred_so,
                pred_c,
                "-lm",
            ],
            cwd=workdir,
            timeout=30,
            fname=fname,
            step=f"compile hyp{hyp_idx}",
        )

        if not ok:
            return None

        ok = run_cmd(
            [
                sys.executable,
                runner_py,
                pred_so,
                payload_json,
            ],
            cwd=workdir,
            timeout=30,
            fname=fname,
            step=f"run io hyp{hyp_idx}",
        )

        if not ok:
            return None

        gcno_paths = glob.glob(os.path.join(workdir, "*.gcno"))

        if not gcno_paths:
            debug(fname, f"hyp{hyp_idx}: no .gcno file generated")
            return None

        for gcno_path in gcno_paths:
            ok = run_cmd(
                [
                    "gcov",
                    "-b",
                    "--json-format",
                    "-o",
                    workdir,
                    gcno_path,
                ],
                cwd=workdir,
                timeout=30,
                fname=fname,
                step=f"gcov hyp{hyp_idx}",
            )

            if not ok:
                return None

        json_paths = glob.glob(os.path.join(workdir, "*.gcov.json.gz"))

        if not json_paths:
            debug(fname, f"hyp{hyp_idx}: no gcov json generated")
            return None

        for p in json_paths:
            cov = _extract_function_coverage_from_gcov_json(
                p,
                target_func=target_func,
                fname=fname,
            )

            if cov is not None:
                return cov

        debug(fname, f"hyp{hyp_idx}: gcov json exists, but failed to extract function coverage")
        return None


def _choose_better_cov(old, new):
    """
    If multiple predictions exist for one task, choose one representative.

    Priority:
      1. higher branch coverage
      2. higher block coverage
      3. higher line coverage
    """
    if old is None:
        return new

    if new is None:
        return old

    old_key = (
        old["branch_cov"] if old["branch_cov"] is not None else -1.0,
        old["block_cov"] if old["block_cov"] is not None else -1.0,
        old["line_cov"] if old["line_cov"] is not None else -1.0,
    )

    new_key = (
        new["branch_cov"] if new["branch_cov"] is not None else -1.0,
        new["block_cov"] if new["block_cov"] is not None else -1.0,
        new["line_cov"] if new["line_cov"] is not None else -1.0,
    )

    return new if new_key > old_key else old


def _eval_one(job):
    fname, entry = job

    pred_paths = _prediction_paths(fname)

    if not pred_paths:
        return {
            "fname": fname,
            "has_prediction": False,
            "compiled_and_ran": False,
            "coverage": None,
        }

    best_cov = None
    compiled_and_ran = False

    for hyp_idx, pred_path in enumerate(pred_paths):
        try:
            with open(pred_path) as f:
                pred_src = f.read()
        except Exception as e:
            debug(fname, f"read prediction failed: {e}")
            continue

        cov = _coverage_one_prediction(
            pred_src=pred_src,
            entry=entry,
            fname=fname,
            hyp_idx=hyp_idx,
        )

        if cov is not None:
            compiled_and_ran = True
            best_cov = _choose_better_cov(best_cov, cov)

    return {
        "fname": fname,
        "has_prediction": True,
        "compiled_and_ran": compiled_and_ran,
        "coverage": best_cov,
    }


def mean(xs):
    xs = [x for x in xs if x is not None]
    return sum(xs) / len(xs) if xs else float("nan")


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))

    with open("data.json") as f:
        data = json.load(f)

    jobs = list(data.items())

    results = []

    with ProcessPoolExecutor(max_workers=max(1, cpu_count() - 1)) as executor:
        futures = [executor.submit(_eval_one, job) for job in jobs]

        for future in tqdm(as_completed(futures), total=len(futures), desc="Coverage"):
            results.append(future.result())

    total = len(data)

    has_preds = [r for r in results if r["has_prediction"]]
    ran = [r for r in results if r["compiled_and_ran"]]
    cov_results = [r for r in results if r["coverage"] is not None]

    line_covs = [
        r["coverage"]["line_cov"]
        for r in cov_results
        if r["coverage"]["line_cov"] is not None
    ]

    branch_covs = [
        r["coverage"]["branch_cov"]
        for r in cov_results
        if r["coverage"]["branch_cov"] is not None
    ]

    block_covs = [
        r["coverage"]["block_cov"]
        for r in cov_results
        if r["coverage"]["block_cov"] is not None
    ]

    line_totals = [
        r["coverage"]["line_total"]
        for r in cov_results
        if r["coverage"]["line_total"] is not None
    ]

    branch_totals = [
        r["coverage"]["branch_total"]
        for r in cov_results
        if r["coverage"]["branch_total"] is not None
    ]

    block_totals = [
        r["coverage"]["blocks"]
        for r in cov_results
        if r["coverage"]["blocks"] is not None
    ]

    print()
    print("[synthesis_coverage]")
    print(f"total tasks       : {total}")
    print(f"has prediction    : {len(has_preds)}/{total}")
    print(f"compiled+ran      : {len(ran)}/{total}")
    print(f"coverage counted  : {len(cov_results)}/{total}")
    print()

    print("macro average:")
    print(
        "func line cov     : %.4f  counted %d/%d"
        % (mean(line_covs), len(line_covs), total)
    )
    print(
        "func branch cov   : %.4f  counted %d/%d"
        % (mean(branch_covs), len(branch_covs), total)
    )
    print(
        "func block cov    : %.4f  counted %d/%d"
        % (mean(block_covs), len(block_covs), total)
    )
    print()

    print("average denominator size:")
    print("avg func lines    : %.2f" % mean(line_totals))
    print("avg func branches : %.2f" % mean(branch_totals))
    print("avg func blocks   : %.2f" % mean(block_totals))

    failed = [r["fname"] for r in results if r["coverage"] is None]

    if failed:
        print()
        print(f"failed coverage tasks: {len(failed)}")
        for name in failed:
            print(f"  {name}")