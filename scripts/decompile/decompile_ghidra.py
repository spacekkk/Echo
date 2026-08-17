import argparse
import json
import logging
import os
import re
import shutil
import warnings
from tqdm import tqdm

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.compiler import Compiler
from pdec.configs import config_from_environment
from pdec.disassembler import collect_benchmark_tasks
from pdec.llm_query import call_llm
from pdec.utils import edit_dist, safe_run, sanitize_filename_component


_SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
_REPO_ROOT = os.path.abspath(os.path.join(_SCRIPT_DIR, "../.."))
_BENCH_ROOT = os.path.join(_REPO_ROOT, "benchmarks")


INLINE_ASM_RE = re.compile(
    r"(?:\b(?:__asm__|__asm|asm)\s*(?:volatile\s*)?\(|"
    r"\b__attribute__\s*\(\s*\(\s*naked\b|"
    r"^\s*#\s*pragma\s+GCC\s+target\b)",
    re.MULTILINE,
)


def extract_c_code(text):
    if text is None:
        return None
    match = re.search(r"```(?:c|C)?\s*(.*?)```", text, re.DOTALL)
    return (match.group(1) if match else text).strip()


def strip_comments_and_literals(code):
    """Blank comments and literals so words such as `asm` inside them are safe."""
    pattern = re.compile(
        r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
        re.DOTALL,
    )
    return pattern.sub(lambda m: "".join("\n" if c == "\n" else " " for c in m.group()), code)


def contains_inline_asm(code):
    return bool(code and INLINE_ASM_RE.search(strip_comments_and_literals(code)))


def clean_c_code(text):
    code = extract_c_code(text)
    if not code:
        return None, "missing C output"
    if contains_inline_asm(code):
        return None, "inline asm rejected"
    return code, None


def collect_inputs(bench_name, jobs=None, chunksize=1, limit=0):
    bench_dir, names, asms = collect_benchmark_tasks(
        bench_name,
        benchmarks_root=_BENCH_ROOT,
        num_workers=jobs,
        disasm_chunksize=chunksize,
        limit=limit,
    )
    _, compiler, compiler_flag, _ = config_from_environment()
    pseudo_dir_name = (
        f".{sanitize_filename_component(compiler)}_"
        f"{sanitize_filename_component(compiler_flag)}_pseudo"
    )
    prior_dir = os.path.join(bench_dir, pseudo_dir_name)
    tasks = []
    for name, asm in zip(names, asms):
        prior_path = os.path.join(prior_dir, name + ".c")
        if not os.path.isfile(prior_path):
            print(f"[WARN] skipping {name}: missing Ghidra pseudo-code, run gen_pseudo.py first")
            continue
        with open(prior_path, encoding="utf-8") as stream:
            tasks.append((name, stream.read(), asm))
    return bench_dir, tasks


def initial_prompt(task_name, prior, truth_asm):
    return f"""You are reconstructing portable C from a Ghidra decompilation and its target assembly.

Write one complete C function which, when compiled with the stated benchmark compiler and flags, reproduces the target assembly as closely as possible. Preserve the ABI, signedness, widths, casts, control-flow shape, expression ordering, and constants indicated by the assembly. Treat Ghidra output as a semantic hint, not authoritative source.

Hard constraints:
- Output ordinary C only. Never use inline assembly (`asm`, `__asm`, or `__asm__`), naked functions, embedded opcodes, or compiler-specific target pragmas.
- Do not paste or encode assembly in C strings.
- Emit exactly one source-defined function and only necessary headers.
- Return only a fenced ```c block, with no explanation.
- The recompiled assembly code should exactly match the target assembly, do not follow the structure of the pseudo code.

Task: {task_name}

Ghidra pseudo-code:
```c
{prior.strip()}
```

Target assembly:
```asm
{truth_asm.strip()}
```"""


def compile_candidate(name, raw, compiler, config, tmp_dir, suffix):
    code, error = clean_c_code(raw)
    if error:
        return code, None, error
    try:
        asm = compiler.apply(
            code,
            config,
            out_path=os.path.join(tmp_dir, f"{name}_{suffix}.o"),
            raise_on_error=True,
        )
    except Exception as exc:
        return code, None, repr(exc)
    return code, asm, None


def decompile(bench_name, model_name, parallel=32, timeout=240,
              jobs=None, chunksize=1, limit=0, out_file=None, keep_tmp=False):
    config, cc, flag_text, flags = config_from_environment()
    print(f"[config] compiler={cc}")
    print(f"[config] flags={flags}")
    bench_dir, tasks = collect_inputs(bench_name, jobs, chunksize, limit)
    tmp_dir = os.path.join(bench_dir, ".ghidra_llm_tmp")
    shutil.rmtree(tmp_dir, ignore_errors=True)
    os.makedirs(tmp_dir)
    compiler = Compiler()
    prompts = [initial_prompt(name, prior, asm) for name, prior, asm in tasks]
    print(f"Querying {len(prompts)} tasks once ...")
    outputs = safe_run(
        parallel,
        call_llm,
        [(prompt, "openai_official", model_name) for prompt in prompts],
        timeout=timeout,
    )
    state = {}
    for (name, prior, truth_asm), raw in tqdm(
        zip(tasks, outputs), total=len(tasks), desc="Recompiling"
    ):
        code, pred_asm, error = compile_candidate(
            name, raw, compiler, config, tmp_dir, "llm"
        )
        dist = edit_dist(truth_asm, pred_asm) if pred_asm is not None else None
        state[name] = {
            "prior": prior,
            "truth_asm": truth_asm,
            "raw_output": raw,
            "pred": code,
            "pred_asm": pred_asm,
            "dist": dist,
            "exact_match": dist == 0 if dist is not None else False,
            "error": error,
        }

    decompile_dir = os.path.join(bench_dir, ".decompile")
    shutil.rmtree(decompile_dir, ignore_errors=True)
    os.makedirs(decompile_dir)
    for name, info in state.items():
        code = info["pred"]
        if not code or contains_inline_asm(code):
            continue
        with open(os.path.join(decompile_dir, name + ".c"), "w", encoding="utf-8") as stream:
            stream.write(code.rstrip() + "\n")

    if out_file is None:
        os.makedirs("records", exist_ok=True)
        bench_name = os.path.basename(os.path.normpath(bench_dir))
        out_file = f"records/.{bench_name}_{model_name}_ghidra_asm_llm.json"
    with open(out_file, "w", encoding="utf-8") as stream:
        json.dump(state, stream, indent=2)
    if not keep_tmp:
        shutil.rmtree(tmp_dir, ignore_errors=True)
    exact = sum(info["exact_match"] for info in state.values())
    generated = sum(info["pred"] is not None for info in state.values())
    print(f"Generated {generated}/{len(state)} functions; exact asm matches: {exact}")
    print(f"Saved C to {decompile_dir}; records to {out_file}")


def parse_args(argv=None):
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench", default="human_eval")
    parser.add_argument("-n", "--name", default="gpt-5.6-luna")
    parser.add_argument("-p", "--parallel", type=int, default=32)
    parser.add_argument("--timeout", type=int, default=240)
    parser.add_argument("-j", "--jobs", type=int)
    parser.add_argument("--disasm-chunksize", type=int, default=1)
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("-o", "--out-file")
    parser.add_argument("--keep-tmp", action="store_true")
    return parser.parse_args(argv)


def main(argv=None):
    args = parse_args(argv)
    if args.limit < 0:
        raise ValueError("--limit must be >= 0")
    decompile(
        args.bench, args.name, args.parallel, args.timeout,
        args.jobs, args.disasm_chunksize, args.limit, args.out_file, args.keep_tmp,
    )


if __name__ == "__main__":
    main()
