import os
import re
import json
import glob
import gzip
import shutil
import subprocess
import tempfile
from pathlib import Path
from multiprocessing import get_context

from deps import *


PRED_DIR = ".c"
NUM_WORKERS = 8
IO_LIMIT = 10

CXX = (
    shutil.which("g++-12")
    or shutil.which("x86_64-linux-gnu-g++-12")
    or shutil.which("g++")
    or shutil.which("clang++-14")
    or "g++"
)

GCOV = (
    shutil.which("gcov-12")
    or shutil.which("x86_64-linux-gnu-gcov-12")
    or shutil.which("gcov")
    or "gcov"
)


def _prediction_paths(task_name, ext="c"):
    primary = os.path.join(PRED_DIR, f"{task_name}.{ext}")
    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(glob.glob(os.path.join(PRED_DIR, f"{task_name}.hyp*.{ext}")))
    )

    return paths


def debug(task_name, msg):
    print(f"[debug/{task_name}] {msg}", flush=True)


def run_cmd(cmd, cwd, timeout, task_name, step):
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
        debug(task_name, f"{step} timeout: {e}")
        return False

    if res.returncode != 0:
        debug(task_name, f"{step} failed")
        debug(task_name, f"cmd = {' '.join(map(str, cmd))}")
        debug(task_name, f"returncode = {res.returncode}")

        if res.stdout:
            debug(task_name, f"stdout:\n{res.stdout}")

        if res.stderr:
            debug(task_name, f"stderr:\n{res.stderr}")

        return False

    return True


def parse_func_name(func_head_types):
    """
    Example:
        extern int foo(int *a, int n)
        int foo(int *a, int n)

    Return:
        foo
    """
    sig = func_head_types.replace("extern", "").strip().rstrip(";")
    m = re.match(r"^(.*?)\s+(\w+)\s*\(.*\)\s*$", sig)
    if not m:
        raise ValueError(f"Cannot parse function signature: {func_head_types!r}")
    return m.group(2)


class CoverageCAssembler:
    """
    Custom assembler backend for deps.Wrapper.

    It compiles the prediction + dummy funcs + C++ wrapper into a
    coverage-instrumented executable.

    The temporary workdir is intentionally kept until cleanup(), because
    gcov needs .gcno/.gcda after the executable has run.
    """

    _ROOT = os.path.dirname(__file__)

    def __init__(self, task_name):
        self.task_name = task_name
        self.workdirs = []

    def __call__(self, c_deps, func_c_signature, func_assembly, cpp_wrapper):
        workdir = tempfile.mkdtemp(prefix=f"exebench_cov_{self.task_name}_")
        self.workdirs.append(workdir)

        exe_path = os.path.join(workdir, "prog.x")
        c_path = os.path.join(workdir, "deps.c")
        cpp_path = os.path.join(workdir, "wrapper.cpp")

        with open(c_path, "w", encoding="utf-8") as f:
            f.write(c_deps)
            f.write("\n")
            f.write(f"extern {func_c_signature};\n")

        cpp_src = re.sub(
            r'extern\s"C"\s\{\s.*\s\}',
            'extern "C" \n{\n#include "' + c_path + '"\n}\n',
            cpp_wrapper,
        )

        with open(cpp_path, "w", encoding="utf-8") as f:
            f.write(cpp_src)

        ok = run_cmd(
            [
                CXX,
                "-fpermissive",
                "-O0",
                "-fprofile-arcs",
                "-ftest-coverage",
                "-o",
                exe_path,
                cpp_path,
                f"-I{self._ROOT}",
                "-lm",
            ],
            cwd=workdir,
            timeout=30,
            task_name=self.task_name,
            step="coverage compile wrapper",
        )

        if not ok or not os.path.exists(exe_path):
            raise RuntimeError("coverage wrapper compile failed")

        os.chmod(exe_path, 0o755)
        return Path(exe_path)

    def cleanup(self):
        for d in self.workdirs:
            shutil.rmtree(d, ignore_errors=True)
        self.workdirs = []


def line_in_ranges(line_no, ranges):
    return any(start <= line_no <= end for start, end in ranges)


def extract_func_cov_from_gcov_json(gcov_json_path, target_func, task_name):
    """
    Extract coverage for target_func from gcov JSON.

    We do not require file name == pred.c because ExeBench's wrapper usually
    includes the generated C code through deps.c.
    """
    try:
        with gzip.open(gcov_json_path, "rt") as f:
            data = json.load(f)
    except Exception as e:
        debug(task_name, f"failed to read gcov json {gcov_json_path}: {e}")
        return None

    for file_entry in data.get("files", []):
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
            continue

        line_total = set()
        line_covered = set()

        branch_total = set()
        branch_covered = set()

        for line in lines:
            line_no = line.get("line_number")
            count = line.get("count")

            if line_no is None:
                continue

            if not line_in_ranges(line_no, func_ranges):
                continue

            if count is not None:
                line_total.add(line_no)
                if count > 0:
                    line_covered.add(line_no)

            for idx, br in enumerate(line.get("branches", [])):
                branch_id = (line_no, idx)
                branch_total.add(branch_id)

                if br.get("count", 0) > 0:
                    branch_covered.add(branch_id)

        return {
            "line_total": line_total,
            "line_covered": line_covered,

            "branch_total": branch_total,
            "branch_covered": branch_covered,

            "blocks": func_blocks,
            "blocks_executed": func_blocks_executed,
        }

    return None


def merge_cov_parts(parts):
    """
    Merge coverage from multiple wrappers / dummy function groups.

    Line and branch coverage are unioned.
    Block coverage is approximated by max blocks_executed / blocks because
    gcov JSON does not expose stable block IDs for easy unioning.
    """
    line_total = set()
    line_covered = set()

    branch_total = set()
    branch_covered = set()

    blocks = None
    max_blocks_executed = None

    for p in parts:
        if p is None:
            continue

        line_total |= p["line_total"]
        line_covered |= p["line_covered"]

        branch_total |= p["branch_total"]
        branch_covered |= p["branch_covered"]

        if p["blocks"] is not None:
            blocks = p["blocks"]

        if p["blocks_executed"] is not None:
            if max_blocks_executed is None:
                max_blocks_executed = p["blocks_executed"]
            else:
                max_blocks_executed = max(max_blocks_executed, p["blocks_executed"])

    if not line_total and not branch_total and blocks is None:
        return None

    line_cov = None
    branch_cov = None
    block_cov = None

    if line_total:
        line_cov = len(line_covered) / len(line_total)

    if branch_total:
        branch_cov = len(branch_covered) / len(branch_total)

    if blocks is not None and blocks > 0 and max_blocks_executed is not None:
        block_cov = max_blocks_executed / blocks

    return {
        "line_cov": line_cov,
        "branch_cov": branch_cov,
        "block_cov": block_cov,

        "line_total": len(line_total),
        "branch_total": len(branch_total),
        "blocks": blocks,
    }


def collect_coverage_from_assembler(assembler, target_func, task_name):
    parts = []

    for workdir in assembler.workdirs:
        gcno_paths = glob.glob(os.path.join(workdir, "*.gcno"))

        if not gcno_paths:
            debug(task_name, f"no .gcno files in {workdir}")
            continue

        for gcno_path in gcno_paths:
            ok = run_cmd(
                [
                    GCOV,
                    "-b",
                    "--json-format",
                    "-o",
                    workdir,
                    gcno_path,
                ],
                cwd=workdir,
                timeout=30,
                task_name=task_name,
                step="gcov",
            )

            if not ok:
                continue

        json_paths = glob.glob(os.path.join(workdir, "*.gcov.json.gz"))

        if not json_paths:
            debug(task_name, f"no gcov json generated in {workdir}")
            continue

        for p in json_paths:
            cov_part = extract_func_cov_from_gcov_json(
                p,
                target_func=target_func,
                task_name=task_name,
            )

            if cov_part is not None:
                parts.append(cov_part)

    return merge_cov_parts(parts)


def run_all_io_pairs_for_coverage(row, pred):
    task_name = row["task_name"]

    io_pairs = row.get("real_io_pairs") or {}
    dummy_funcs = io_pairs.get("dummy_funcs") or []
    inputs = io_pairs.get("input") or []
    outputs = io_pairs.get("output") or []

    dummy_funcs = dummy_funcs[:IO_LIMIT]
    inputs = inputs[:IO_LIMIT]
    outputs = outputs[:IO_LIMIT]

    if not dummy_funcs or not inputs:
        debug(task_name, "missing real_io_pairs")
        return None

    try:
        target_func = parse_func_name(row["func_head_types"])
    except Exception as e:
        debug(task_name, f"parse func name failed: {e}")
        return None

    assembler = CoverageCAssembler(task_name)
    wrappers = {}

    try:
        for dummy_funcs_src, inp, expected in zip(dummy_funcs, inputs, outputs):
            if dummy_funcs_src not in wrappers:
                c_deps = pred

                if dummy_funcs_src is not None:
                    c_deps = c_deps + "\n" + dummy_funcs_src

                wrappers[dummy_funcs_src] = Wrapper(
                    c_deps=c_deps,
                    func_c_signature=row["func_head_types"].replace("extern", ""),
                    func_assembly="",
                    cpp_wrapper=row["real_exe_wrapper"],
                    assembler_backend=assembler,
                )

            try:
                _ = wrappers[dummy_funcs_src](
                    exebench_dict_to_dict(inp)
                )
            except Exception as ex:
                debug(task_name, f"run IO failed: {ex}")
                return None

        cov = collect_coverage_from_assembler(
            assembler,
            target_func=target_func,
            task_name=task_name,
        )

        return cov

    finally:
        assembler.cleanup()


def choose_better_cov(old, new):
    """
    Multiple .hyp*.c predictions for one task:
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


def worker(row):
    task_name = row["task_name"]
    pred_paths = _prediction_paths(task_name, "c")

    if not pred_paths:
        debug(task_name, "no prediction found")
        return {
            "task_name": task_name,
            "has_prediction": False,
            "compiled_and_ran": False,
            "coverage": None,
        }

    best_cov = None
    compiled_and_ran = False

    for hyp_idx, pred_path in enumerate(pred_paths):
        try:
            with open(pred_path, "r", encoding="utf-8") as f:
                pred = f.read()
        except Exception as e:
            debug(task_name, f"read prediction failed: {e}")
            continue

        cov = run_all_io_pairs_for_coverage(row, pred)

        if cov is not None:
            compiled_and_ran = True
            best_cov = choose_better_cov(best_cov, cov)

    return {
        "task_name": task_name,
        "has_prediction": True,
        "compiled_and_ran": compiled_and_ran,
        "coverage": best_cov,
    }


def run_parallel(data):
    ctx = get_context("spawn")

    results = []

    with ctx.Pool(processes=NUM_WORKERS, maxtasksperchild=1) as pool:
        for i, result in enumerate(pool.imap_unordered(worker, data, chunksize=1), start=1):
            print(f"[progress] {i}/{len(data)} done", flush=True)
            results.append(result)

    return results


def mean(xs):
    xs = [x for x in xs if x is not None]
    return sum(xs) / len(xs) if xs else float("nan")


if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))

    with open("data.json", encoding="utf-8") as f:
        data = json.load(f)

    print(f"[config] PRED_DIR  = {PRED_DIR}")
    print(f"[config] CXX       = {CXX}")
    print(f"[config] GCOV      = {GCOV}")
    print(f"[config] workers   = {NUM_WORKERS}")
    print(f"[config] IO_LIMIT  = {IO_LIMIT}")

    results = run_parallel(data)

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
    print("[exebench_coverage]")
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

    failed = [r["task_name"] for r in results if r["coverage"] is None]

    if failed:
        print()
        print(f"failed coverage tasks: {len(failed)}")
        for name in failed:
            print(f"  {name}")