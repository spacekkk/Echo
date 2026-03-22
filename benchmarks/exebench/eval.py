import os
import re
import json
import shutil
import subprocess
import tempfile
from pathlib import Path
from multiprocessing import Pool, cpu_count

from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import Config
from deps import *

config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
gcc    = "../../scripts/cc/gcc/12/bin/gcc"
_CLANG = "clang"


# ---------------------------------------------------------------------------
# Forklift-style assembler backend: clang -O0 -c .ll → .o, then g++ link
# ---------------------------------------------------------------------------

class _ClangLLAssembler:
    """Assembler backend that compiles LLVM IR with clang instead of assembling .s with g++."""
    _ROOT = os.path.dirname(__file__)

    def __call__(self, c_deps, func_c_signature, func_assembly, cpp_wrapper):
        with tempfile.TemporaryDirectory() as workdir:
            exe_path = os.path.join(workdir, "prog.x")
            ll_path  = os.path.join(workdir, "func.ll")
            obj_path = os.path.join(workdir, "func.o")
            c_path   = os.path.join(workdir, "deps.c")
            cpp_path = os.path.join(workdir, "wrapper.cpp")

            # Compile LLVM IR → object file
            with open(ll_path, "w") as f:
                f.write(func_assembly)
            subprocess.run(
                [_CLANG, "-O0", "-c", ll_path, "-o", obj_path],
                capture_output=True, timeout=30,
            )
            if not os.path.exists(obj_path):
                raise RuntimeError("clang .ll → .o failed")

            # Write C deps with forward declaration
            with open(c_path, "w") as f:
                f.write(c_deps + f'\nextern {func_c_signature};\n')

            # Patch cpp_wrapper to #include the C deps file
            cpp_src = re.sub(
                r'extern\s"C"\s\{\s.*\s\}',
                'extern "C" \n{\n#include "' + c_path + '"\n}\n',
                cpp_wrapper,
            )
            with open(cpp_path, "w") as f:
                f.write(cpp_src)

            # Link everything
            subprocess.run(
                ["g++", "-fpermissive", "-O0", "-o", exe_path,
                 cpp_path, obj_path, f"-I{self._ROOT}"],
                capture_output=True, timeout=30, check=True,
            )

            # Copy to stable path (workdir is deleted on exit)
            stable = tempfile.NamedTemporaryFile(
                prefix="exebench_forklift_", suffix=".x", delete=False
            )
            stable.close()
            shutil.copy2(exe_path, stable.name)
            os.chmod(stable.name, 0o755)
            return Path(stable.name)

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



psychec_gen_path = "../../../psychec/psychecgen"
psychec_solver_path = "../../../psychec/psychecsolver-exe"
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



need_header = True

def worker(row):
    cc = Compiler()
    task_name     = row["task_name"]
    decompile_dir = row.get("_decompile_dir", ".decompile")
    is_forklift   = row.get("_is_forklift", False)

    try:
        bin_path  = f".binary/{task_name}.o"
        pred_path = (f"{decompile_dir}/{task_name}.ll" if is_forklift
                     else f"{decompile_dir}/{task_name}.c")

        if not os.path.exists(pred_path):
            return None

        with open(pred_path, "r") as f:
            pred = f.read()

        # --- assembly comparison ---
        if is_forklift:
            synth_deps = row.get('synth_deps') or ''
            func_def   = row.get('func_def', '')
            gt_src     = (synth_deps.rstrip() + '\n' + func_def) if synth_deps.strip() else func_def
            gt_asm     = _clang_asm_from_c(gt_src, cc.disassembler)
            asm        = _clang_asm_from_ll(pred, cc.disassembler)
            if gt_asm is None or asm is None:
                print(f"ERR {task_name} clang compile failed")
                return None
        else:
            gt_asm = cc.disassembler.apply(bin_path)
            if need_header:
                header = infer_header(pred_path)
                pred   = header + "\n" + pred
            asm = cc.apply(pred, config)

        dist  = edit_dist(gt_asm, asm)
        match = False
        valid = False

        if dist == 0:
            match = True
            valid = True
            return (task_name, dist, valid, match)

        # --- IO functional test ---
        if is_forklift:
            try:
                synth_wrapper = Wrapper(
                    c_deps=row['synth_io_pairs']['dummy_funcs'][0],
                    func_c_signature=row['func_head_types'].replace('extern', ''),
                    func_assembly=pred,
                    cpp_wrapper=row['synth_exe_wrapper'],
                    assembler_backend=_ClangLLAssembler(),
                )
                observed_output = synth_wrapper(
                    exebench_dict_to_dict(row['synth_io_pairs']['input'][0])
                )
                valid = diff_io(
                    observed_output=observed_output,
                    expected_output=exebench_dict_to_dict(
                        row['synth_io_pairs']['output'][0]
                    ),
                )
            except Exception as ex:
                print(ex)
                valid = False
        else:
            synth_wrapper = Wrapper(
                c_deps=pred + "\n" + row['synth_io_pairs']['dummy_funcs'][0],
                func_c_signature=row['func_head_types'].replace('extern', ''),
                func_assembly=None,
                cpp_wrapper=row['synth_exe_wrapper'],
            )
            try:
                observed_output = synth_wrapper(
                    exebench_dict_to_dict(row['synth_io_pairs']['input'][0])
                )
                valid = diff_io(
                    observed_output=observed_output,
                    expected_output=exebench_dict_to_dict(
                        row['synth_io_pairs']['output'][0]
                    ),
                )
            except Exception as ex:
                print(ex)
                valid = False

        res = (task_name, dist, valid, match)
        print(res)
        return res

    except Exception as e:
        print("ERR", task_name, e)
        return None


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("-m", "--model", default="pdec",
                        help="Model name: 'pdec' → .decompile/, 'slade' → .decompile_slade/, etc.")
    args = parser.parse_args()
    decompile_dir = ".decompile" if args.model == "pdec" else f".decompile_{args.model}"

    with open("data.json") as f:
        data = json.load(f)
        data = data

    is_forklift = args.model.startswith('forklift')
    for row in data:
        row["_decompile_dir"] = decompile_dir
        row["_is_forklift"]   = is_forklift

    with Pool(cpu_count()) as p:
        results = list(p.map(worker, data))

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

    print(f"\n[exebench/{args.model}] Evaluated {len(dists)}/{len(data)} tasks "
          f"({len(data) - len(dists)} missing from {decompile_dir}/)")
    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists) if dists else float("nan")))