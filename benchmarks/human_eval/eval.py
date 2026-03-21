import os
import json
import tempfile
import subprocess
from multiprocessing import Pool, cpu_count

from pdec.disassembler import DisAssembler
from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import edit_dist

config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
gcc    = "../../scripts/cc/gcc/12/bin/gcc"
_CLANG = "clang"

# Turn this on for llm4dec / slade
need_header = True

# ---------------------------------------------------------------------------
# Forklift helpers — Clang-based compilation for .ll predictions
# ---------------------------------------------------------------------------

def _clang_asm_from_ll(ll_src, disassembler):
    """Compile LLVM IR → .o with clang -O3 → disassemble. Returns asm str or None."""
    with tempfile.TemporaryDirectory() as workdir:
        ll_path  = os.path.join(workdir, "task.ll")
        bin_path = os.path.join(workdir, "task.o")
        with open(ll_path, "w") as f:
            f.write(ll_src)
        r = subprocess.run(
            [_CLANG, "-O3", "-c", ll_path, "-o", bin_path],
            capture_output=True, timeout=30,
        )
        if not os.path.exists(bin_path):
            return None
        return disassembler.apply(bin_path)


def _clang_asm_from_c(c_src, disassembler):
    """Compile C → .o with clang -O3 → disassemble (ground truth for forklift)."""
    with tempfile.TemporaryDirectory() as workdir:
        c_path   = os.path.join(workdir, "task.c")
        bin_path = os.path.join(workdir, "task.o")
        with open(c_path, "w") as f:
            f.write(c_src)
        r = subprocess.run(
            [_CLANG, "-O3", "-c", c_path, "-o", bin_path],
            capture_output=True, timeout=30,
        )
        if not os.path.exists(bin_path):
            return None
        return disassembler.apply(bin_path)


# ---------------------------------------------------------------------------
# Worker
# ---------------------------------------------------------------------------

def worker(item):
    cc = Compiler()

    task_name     = item["task_name"]
    test          = item["test"]
    decompile_dir = item.get("_decompile_dir", ".decompile")
    is_forklift   = item.get("_is_forklift", False)

    bin_path  = f".binary/{task_name}.o"
    pred_path = (f"{decompile_dir}/{task_name}.ll" if is_forklift
                 else f"{decompile_dir}/{task_name}.c")

    if not os.path.exists(pred_path):
        return None

    with open(pred_path, "r") as f:
        pred = f.read()

    # --- assembly comparison ---
    if is_forklift:
        func_dep = item.get("func_dep") or ""
        func     = item.get("func", "")
        gt_src   = (func_dep.rstrip() + "\n" + func) if func_dep.strip() else func
        gt_asm   = _clang_asm_from_c(gt_src, cc.disassembler)
        asm      = _clang_asm_from_ll(pred, cc.disassembler)
        if gt_asm is None or asm is None:
            return None
    else:
        gt_asm = cc.disassembler.apply(bin_path)
        if need_header:
            pred = item["func_dep"] + "\n" + pred
        asm = cc.apply(pred, config)

    dist  = edit_dist(gt_asm, asm)
    match = (dist == 0)
    if match:
        return (task_name, 0, True, True)

    # --- IO functional test ---
    valid    = False
    exe_path = f".eval/{task_name}"

    if is_forklift:
        # clang can compile .c (test harness) + .ll (prediction) together
        test_c_path = f".eval/{task_name}_test.c"
        with open(test_c_path, "w") as f:
            f.write(test)
        try:
            subprocess.run(
                [_CLANG, "-O0", test_c_path, pred_path, "-o", exe_path, "-lm"],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=30,
            )
            subprocess.run(
                [exe_path], check=True,
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=5,
            )
            valid = True
        except Exception:
            valid = False
    else:
        test_c_path = f".eval/{task_name}.c"
        with open(test_c_path, "w") as f:
            f.write(pred + "\n" + test)
        try:
            subprocess.run(
                [gcc, "-O0", test_c_path, "-o", exe_path, "-lm"],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
            )
            subprocess.run(
                [exe_path], check=True,
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=5,
            )
            valid = True
        except Exception:
            valid = False

    res = (task_name, dist, match, valid)
    return res


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("-m", "--model", default="pdec",
                        help="Model name: 'pdec' → .decompile/, 'slade' → .decompile_slade/, etc.")
    args = parser.parse_args()
    decompile_dir = ".decompile" if args.model == "pdec" else f".decompile_{args.model}"
    is_forklift   = args.model.startswith('forklift')

    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".eval", exist_ok=True)

    for item in data:
        item["_decompile_dir"] = decompile_dir
        item["_is_forklift"]   = is_forklift

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

    results = [r for r in results if r is not None]

    total   = len(data)
    dists   = [r[1] for r in results]
    matches = [r for r in results if r[2]]
    valids  = [r for r in results if r[3]]

    print(f"\n[human_eval/{args.model}] Evaluated {len(results)}/{total} tasks "
          f"({total - len(results)} missing from {decompile_dir}/)")
    print("exe ratio    : %.4f" % (len(valids)  / total))
    print("match ratio  : %.4f" % (len(matches) / total))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))
