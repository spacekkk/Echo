import os
import json
import glob
import gzip
import tempfile
import subprocess
from multiprocessing import Pool, cpu_count


DECOMPILE_DIR = ".c"


def prediction_paths(task_name):
    primary = os.path.join(DECOMPILE_DIR, f"{task_name}.c")
    paths = []

    if os.path.exists(primary):
        paths.append(primary)

    paths.extend(
        sorted(glob.glob(os.path.join(DECOMPILE_DIR, f"{task_name}.hyp*.c")))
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
        debug(task_name, f"cmd = {' '.join(cmd)}")
        debug(task_name, f"returncode = {res.returncode}")

        if res.stdout:
            debug(task_name, f"stdout:\n{res.stdout}")

        if res.stderr:
            debug(task_name, f"stderr:\n{res.stderr}")

        return False

    return True


def line_in_ranges(line_no, ranges):
    return any(start <= line_no <= end for start, end in ranges)


def extract_func0_coverage_from_gcov_json(gcov_json_path, task_name):
    """
    Only count pred.c::func0.

    Return:
        {
            "line_cov": float or None,
            "branch_cov": float or None,
            "block_cov": float or None,

            "line_covered": int,
            "line_total": int,

            "branch_covered": int,
            "branch_total": int,

            "blocks_executed": int or None,
            "blocks": int or None,
        }
    """
    try:
        with gzip.open(gcov_json_path, "rt") as f:
            data = json.load(f)
    except Exception as e:
        debug(task_name, f"failed to read gcov json: {e}")
        return None

    for file_entry in data.get("files", []):
        file_name = os.path.basename(file_entry.get("file", ""))

        if file_name != "pred.c":
            continue

        funcs = file_entry.get("functions", [])
        lines = file_entry.get("lines", [])

        func0_ranges = []
        func0_blocks = None
        func0_blocks_executed = None

        for fn in funcs:
            name = fn.get("name") or fn.get("demangled_name")
            if name != "func0":
                continue

            start = fn.get("start_line")
            end = fn.get("end_line")

            if start is not None and end is not None:
                func0_ranges.append((start, end))

            func0_blocks = fn.get("blocks")
            func0_blocks_executed = fn.get("blocks_executed")

        if not func0_ranges:
            debug(task_name, "func0 range not found in pred.c")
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

            if not line_in_ranges(line_no, func0_ranges):
                continue

            # line coverage
            if count is not None:
                line_total += 1
                if count > 0:
                    line_covered += 1

            # branch coverage
            for br in line.get("branches", []):
                branch_total += 1

                # gcov JSON with -b should contain branch count.
                # count > 0 means this branch edge was taken at least once.
                if br.get("count", 0) > 0:
                    branch_covered += 1

        line_cov = None
        branch_cov = None
        block_cov = None

        if line_total > 0:
            line_cov = line_covered / line_total

        if branch_total > 0:
            branch_cov = branch_covered / branch_total

        if func0_blocks is not None and func0_blocks > 0:
            block_cov = func0_blocks_executed / func0_blocks

        return {
            "line_cov": line_cov,
            "branch_cov": branch_cov,
            "block_cov": block_cov,

            "line_covered": line_covered,
            "line_total": line_total,

            "branch_covered": branch_covered,
            "branch_total": branch_total,

            "blocks_executed": func0_blocks_executed,
            "blocks": func0_blocks,
        }

    debug(task_name, "pred.c not found in gcov json")
    return None


def coverage_func0(pred_src, test_src, task_name, hyp_idx):
    """
    Temporary layout:

        pred.c
        test_wrapper.c:
            #include "pred.c"
            <test harness>

    Compile:
        gcc -O0 -fprofile-arcs -ftest-coverage test_wrapper.c -o a.out -lm

    Run:
        ./a.out

    Collect:
        gcov -b --json-format -o workdir *.gcno

    Parse:
        pred.c::func0 only
    """
    with tempfile.TemporaryDirectory() as workdir:
        pred_c = os.path.join(workdir, "pred.c")
        wrapper_c = os.path.join(workdir, "test_wrapper.c")
        exe = os.path.join(workdir, "a.out")

        with open(pred_c, "w") as f:
            f.write(pred_src)

        with open(wrapper_c, "w") as f:
            f.write('#include "pred.c"\n')
            f.write(test_src)

        ok = run_cmd(
            [
                "gcc",
                "-O0",
                "-fprofile-arcs",
                "-ftest-coverage",
                wrapper_c,
                "-o",
                exe,
                "-lm",
            ],
            cwd=workdir,
            timeout=30,
            task_name=task_name,
            step=f"compile hyp{hyp_idx}",
        )
        if not ok:
            return None

        ok = run_cmd(
            [exe],
            cwd=workdir,
            timeout=5,
            task_name=task_name,
            step=f"run hyp{hyp_idx}",
        )
        if not ok:
            return None

        gcno_paths = glob.glob(os.path.join(workdir, "*.gcno"))

        if not gcno_paths:
            debug(task_name, f"hyp{hyp_idx}: no .gcno file generated")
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
                task_name=task_name,
                step=f"gcov hyp{hyp_idx}",
            )
            if not ok:
                return None

        json_paths = glob.glob(os.path.join(workdir, "*.gcov.json.gz"))

        if not json_paths:
            debug(task_name, f"hyp{hyp_idx}: no gcov json generated")
            return None

        for p in json_paths:
            cov = extract_func0_coverage_from_gcov_json(p, task_name)
            if cov is not None:
                return cov

        debug(task_name, f"hyp{hyp_idx}: gcov json exists, but failed to extract func0 coverage")
        return None


def choose_better_cov(old, new):
    """
    If multiple predictions exist for the same task, choose one representative.

    Priority:
        1. Higher branch coverage
        2. Higher block coverage
        3. Higher line coverage

    Branch coverage is more meaningful than line coverage, so it is first.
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


def worker(item):
    task_name = item["task_name"]
    test = item["test"]

    pred_paths = prediction_paths(task_name)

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
        with open(pred_path, "r") as f:
            pred = f.read()

        cov = coverage_func0(
            pred_src=pred,
            test_src=test,
            task_name=task_name,
            hyp_idx=hyp_idx,
        )

        if cov is not None:
            compiled_and_ran = True
            best_cov = choose_better_cov(best_cov, cov)

    return {
        "task_name": task_name,
        "has_prediction": True,
        "compiled_and_ran": compiled_and_ran,
        "coverage": best_cov,
    }


def mean(xs):
    xs = [x for x in xs if x is not None]
    return sum(xs) / len(xs) if xs else float("nan")


if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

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
    print("[coverage_eval]")
    print(f"total tasks       : {total}")
    print(f"has prediction    : {len(has_preds)}/{total}")
    print(f"compiled+ran      : {len(ran)}/{total}")
    print(f"coverage counted  : {len(cov_results)}/{total}")
    print()

    print("macro average:")
    print(
        "func0 line cov    : %.4f  counted %d/%d"
        % (mean(line_covs), len(line_covs), total)
    )
    print(
        "func0 branch cov  : %.4f  counted %d/%d"
        % (mean(branch_covs), len(branch_covs), total)
    )
    print(
        "func0 block cov   : %.4f  counted %d/%d"
        % (mean(block_covs), len(block_covs), total)
    )
    print()

    print("average denominator size:")
    print("avg func0 lines   : %.2f" % mean(line_totals))
    print("avg func0 branches: %.2f" % mean(branch_totals))
    print("avg func0 blocks  : %.2f" % mean(block_totals))

    failed = [r["task_name"] for r in results if r["coverage"] is None]

    if failed:
        print()
        print(f"failed coverage tasks: {len(failed)}")
        for name in failed:
            print(f"  {name}")