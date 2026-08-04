import os
import re
import json
import shlex
import shutil
import argparse
import logging
import warnings
import difflib
from tqdm import tqdm
from concurrent.futures import ProcessPoolExecutor

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.disassembler import DisAssembler
from pdec.utils import safe_run, gen_diff, format_c_code
from pdec.normalize import normalize_c_code
from pdec.llm_query import call_llm


DIST_EPS = 1e-4


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def extract_c_code(text: str):
    """
    Extract C code from an LLM response.

    Prefer a fenced ```c ... ``` block.
    If no fenced block exists, return the raw text.
    """
    if text is None:
        return None

    pattern = r"```(?:c|C)?\s*(.*?)```"
    match = re.search(pattern, text, re.DOTALL)
    if match:
        return match.group(1).strip()

    return text.strip()


def clean_c_code(code: str, do_format: bool = True, do_normalize: bool = True):
    """
    Extract, format, and normalize C code before compiling/writing.

    format_c_code / normalize_c_code are best-effort here. If either fails,
    the original extracted code is kept.
    """
    code = extract_c_code(code)
    if code is None:
        return None

    code = code.strip()

    if do_format:
        try:
            code = format_c_code(code)
        except Exception as e:
            print(f"[WARN] format_c_code failed: {repr(e)}")

    if do_normalize:
        try:
            code = normalize_c_code(code)
        except Exception as e:
            print(f"[WARN] normalize_c_code failed: {repr(e)}")

    return code.strip()


def calc_asm_dist(truth_asm: str, pred_asm: str) -> float:
    """
    Calculate asm distance.

    First tries common distance helpers from pdec.utils if they exist.
    Falls back to difflib normalized line-level edit distance.
    """
    import pdec.utils as pdec_utils

    candidate_names = [
        "asm_dist",
        "asm_distance",
        "calc_asm_dist",
        "calc_dist",
        "compute_dist",
        "get_dist",
        "distance",
    ]

    for name in candidate_names:
        fn = getattr(pdec_utils, name, None)
        if fn is None:
            continue

        try:
            return float(fn(truth_asm, pred_asm))
        except TypeError:
            try:
                return float(fn(pred_asm, truth_asm))
            except Exception:
                pass
        except Exception:
            pass

    truth_lines = truth_asm.splitlines()
    pred_lines = pred_asm.splitlines()

    if not truth_lines and not pred_lines:
        return 0.0

    ratio = difflib.SequenceMatcher(None, pred_lines, truth_lines).ratio()
    return 1.0 - ratio


def _disasm_one(bin_path: str):
    disasm = DisAssembler()
    try:
        asm = disasm.apply(bin_path)
        return bin_path, asm, None
    except Exception as e:
        return bin_path, None, repr(e)


def parallel_disassemble(bin_paths, num_workers=None, chunksize=1):
    results = {}
    errors = {}

    with ProcessPoolExecutor(max_workers=num_workers) as ex:
        for bin_path, asm, err in tqdm(
            ex.map(_disasm_one, bin_paths, chunksize=chunksize),
            total=len(bin_paths),
            desc="Disassembling truth binaries",
        ):
            if err is not None:
                errors[bin_path] = err
            results[bin_path] = asm

    asms = [results[p] for p in bin_paths]

    if errors:
        print(f"[WARN] {len(errors)} disassembly failures:")
        for path, err in errors.items():
            print(f"  - {path}: {err}")

    return asms


def collect_truth_asms(bench_dir: str, task_names_needed=None, num_workers=None, disasm_chunksize=1):
    """
    Re-disassemble benchmark .binary/*.o files to obtain trusted truth asm.

    We do not trust gt_asm stored in the input records JSON.

    If task_names_needed is provided, only those task binaries are disassembled.
    """
    bin_dir = os.path.join(bench_dir, ".binary")
    if not os.path.isdir(bin_dir):
        raise FileNotFoundError(f"Cannot find binary directory: {bin_dir}")

    if task_names_needed is None:
        task_names = [
            x.replace(".o", "")
            for x in os.listdir(bin_dir)
            if x.endswith(".o")
        ]
        task_names.sort()
    else:
        task_names = sorted(task_names_needed)

    bin_paths = [os.path.join(bin_dir, f"{task_name}.o") for task_name in task_names]

    missing = [p for p in bin_paths if not os.path.exists(p)]
    if missing:
        raise FileNotFoundError(
            "Some task binaries are missing:\n" + "\n".join(missing[:20])
        )

    print("Re-disassembling benchmark binaries for repair-needed tasks ...")
    asms = parallel_disassemble(
        bin_paths,
        num_workers=num_workers,
        chunksize=disasm_chunksize,
    )

    truth_asm_by_task = {
        task_name: asm
        for task_name, asm in zip(task_names, asms)
    }

    return truth_asm_by_task


def load_prior_for_task(bench_dir: str, task_name: str):
    """
    Load Ghidra pseudo-code prior from:
        {bench_dir}/.prior/{task_name}.c

    Returns None if the prior file does not exist.
    """
    prior_path = os.path.join(bench_dir, ".prior", f"{task_name}.c")
    if not os.path.exists(prior_path):
        return None

    with open(prior_path, "r") as f:
        return f.read()


def load_priors_for_tasks(bench_dir: str, task_names):
    """
    Load Ghidra pseudo-code priors for selected tasks.

    Missing priors are allowed and recorded as None.
    """
    priors = {}
    missing = []

    for task_name in sorted(task_names):
        prior = load_prior_for_task(bench_dir, task_name)
        priors[task_name] = prior
        if prior is None:
            missing.append(task_name)

    if missing:
        print(f"[WARN] Missing Ghidra priors for {len(missing)} repair candidates.")
        print("[WARN] First missing prior tasks: " + ", ".join(missing[:20]))

    return priors


def compile_pred_to_asm(
    task_name: str,
    pred: str,
    compiler: Compiler,
    config: Config,
    tmp_dir: str,
    suffix: str = "",
    do_format: bool = True,
    do_normalize: bool = True,
):
    """
    Compile selected C code to obtain pred_asm.

    The JSON gt_asm/asms are intentionally ignored.
    """
    code = clean_c_code(
        pred,
        do_format=do_format,
        do_normalize=do_normalize,
    )
    if code is None:
        return None, None, "missing_pred"

    safe_suffix = f"_{suffix}" if suffix else ""
    out_path = os.path.join(tmp_dir, f"{task_name}{safe_suffix}.o")

    try:
        asm = compiler.apply(code, config, out_path=out_path)
    except Exception as e:
        return code, None, repr(e)

    if asm is None:
        return code, None, "compiler.apply returned None"

    return code, asm, None


def build_repair_prompt(task_name: str, pred: str, asm_diff: str, prior: str = None) -> str:
    prior_block = ""
    if prior is not None and prior.strip():
        prior_block = f"""

Ghidra pseudo code prior:
```c
{prior.strip()}
```

You may use the Ghidra pseudo code as an additional reference for the computation semantics.
The Ghidra pseudo code may be noisy or syntactically different from the target C source, so do not copy it blindly.
Prefer minimal edits to the predicted C code when the assembly diff is already localized.
"""

    return f"""
You are repairing a neural decompilation result from the assembly difference.

First, reason about the computation semantics, then about the assembly difference.
Please make the smallest change to the C code to make the assembly match.

You are given:
1. A predicted C function from neural decompilation.
2. An assembly diff from pred.asm to truth.asm.
3. Optionally, a Ghidra pseudo-code prior that may help recover the intended semantics.

Your task:
- Use the assembly diff as the primary signal.
- Use the Ghidra pseudo-code prior as an auxiliary semantic reference when helpful.
- Make the smallest possible change to the predicted C code.
- Do not rewrite the program from scratch.
- Do not add explanations.
- Please include necessary headers only if they are needed.
- Your output should contain only one C function.
- Return the corrected program wrapped with ```c ```.

Task name:
{task_name}

Predicted C code:
```c
{pred}
```

Assembly diff:
```diff
{asm_diff}
```
{prior_block}
""".strip()


def load_records(in_file: str) -> dict:
    with open(in_file, "r") as f:
        return json.load(f)


def get_best_pred_by_sorted_dists(info: dict):
    """
    Sort candidates by dists ascending, then return the best candidate.

    The selected candidate is:
        best_idx = argmin(dists)
        best_pred = preds[best_idx]
        best_dist = dists[best_idx]

    Returns:
        best_pred, best_dist, best_idx, sorted_indices
    """
    preds = info.get("preds", [])
    dists = info.get("dists", [])

    if not preds:
        return None, None, None, []

    if not dists:
        return preds[0], None, 0, [0]

    n = min(len(preds), len(dists))
    if n == 0:
        return None, None, None, []

    if len(preds) != len(dists):
        print(
            f"[WARN] len(preds) != len(dists): "
            f"len(preds)={len(preds)}, len(dists)={len(dists)}. "
            f"Only first {n} paired entries are considered."
        )

    sorted_indices = sorted(range(n), key=lambda i: dists[i])
    best_idx = sorted_indices[0]

    return preds[best_idx], float(dists[best_idx]), best_idx, sorted_indices


def should_accept_repair(old_dist: float, new_dist: float, eps: float = DIST_EPS):
    """
    Accept repaired code only if the distance reduction is greater than eps.
    """
    improvement = old_dist - new_dist
    return improvement > eps, improvement


def repair_records(
    in_file: str,
    bench_dir: str,
    model_name: str,
    out_file: str = None,
    repeat: int = 1,
    parallel: int = 64,
    timeout: int = 60 * 4,
    jobs: int = None,
    disasm_chunksize: int = 1,
    keep_tmp: bool = False,
    do_format: bool = True,
    do_normalize: bool = True,
    improvement_eps: float = DIST_EPS,
    print_first_prompt: bool = False,
    use_prior: bool = True,
):
    assert repeat == 1, "Currently only repeat == 1 is supported."

    payload = load_records(in_file)

    if out_file is None:
        bench_name = os.path.basename(os.path.normpath(bench_dir))
        os.makedirs("records", exist_ok=True)
        prior_tag = "with_prior" if use_prior else "no_prior"
        out_file = f"records/.{bench_name}_{model_name}_sort_dists_repair_accept_improved_{prior_tag}.json"

    config, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")
    print(f"[config] improvement eps  = {improvement_eps}")
    print(f"[config] use prior        = {use_prior}")

    final_results = {}
    repair_candidates = {}

    print("Sorting candidates by dists and selecting best pred ...")

    for task_name in tqdm(sorted(payload.keys()), total=len(payload), desc="Selecting"):
        info = payload[task_name]
        best_pred, best_dist, best_idx, sorted_indices = get_best_pred_by_sorted_dists(info)

        if best_pred is None:
            final_results[task_name] = {
                "mode": "missing_pred",
                "best_idx": best_idx,
                "best_dist": best_dist,
                "sorted_indices": sorted_indices,
                "pred": None,
                "original_pred": None,
                "prior": None,
                "truth_asm": None,
                "pred_asm": None,
                "asm_diff": None,
                "repair_dist": None,
                "dist_improvement": None,
                "repair_accepted": False,
                "compile_error": "missing preds",
            }
            continue

        best_code = clean_c_code(
            best_pred,
            do_format=do_format,
            do_normalize=do_normalize,
        )

        if best_dist is None:
            final_results[task_name] = {
                "mode": "missing_dists",
                "best_idx": best_idx,
                "best_dist": None,
                "sorted_indices": sorted_indices,
                "pred": best_code,
                "original_pred": best_pred,
                "prior": None,
                "truth_asm": None,
                "pred_asm": None,
                "asm_diff": None,
                "repair_dist": None,
                "dist_improvement": None,
                "repair_accepted": False,
                "compile_error": "missing dists; used preds[0] without repair",
            }
            continue

        if best_dist == 0:
            final_results[task_name] = {
                "mode": "exact_match_best_dist",
                "best_idx": best_idx,
                "best_dist": best_dist,
                "sorted_indices": sorted_indices,
                "pred": best_code,
                "original_pred": best_pred,
                "prior": None,
                "truth_asm": None,
                "pred_asm": None,
                "asm_diff": None,
                "repair_dist": None,
                "dist_improvement": None,
                "repair_accepted": False,
                "compile_error": None,
            }
        else:
            repair_candidates[task_name] = {
                "best_idx": best_idx,
                "best_dist": best_dist,
                "sorted_indices": sorted_indices,
                "original_pred": best_pred,
                "pred_code": best_code,
            }

    print(f"Exact-match by best dist == 0: {sum(1 for x in final_results.values() if x.get('mode') == 'exact_match_best_dist')}")
    print(f"Repair-needed by best dist > 0: {len(repair_candidates)}")
    print(f"Missing preds: {sum(1 for x in final_results.values() if x.get('mode') == 'missing_pred')}")
    print(f"Missing dists: {sum(1 for x in final_results.values() if x.get('mode') == 'missing_dists')}")

    truth_asm_by_task = {}
    prior_by_task = {}

    if repair_candidates:
        truth_asm_by_task = collect_truth_asms(
            bench_dir=bench_dir,
            task_names_needed=repair_candidates.keys(),
            num_workers=jobs,
            disasm_chunksize=disasm_chunksize,
        )

        if use_prior:
            prior_by_task = load_priors_for_tasks(
                bench_dir=bench_dir,
                task_names=repair_candidates.keys(),
            )
        else:
            prior_by_task = {task_name: None for task_name in repair_candidates}

    compiler = Compiler()

    repair_prompts = []
    repair_meta = []

    tmp_root = os.path.join(bench_dir, ".repair_tmp_binary")
    if os.path.exists(tmp_root):
        shutil.rmtree(tmp_root)
    os.makedirs(tmp_root, exist_ok=True)

    if repair_candidates:
        print("Compiling best preds and generating asm diffs ...")

    for task_name in tqdm(
        sorted(repair_candidates.keys()),
        total=len(repair_candidates),
        desc="Preparing repair",
    ):
        meta = repair_candidates[task_name]

        truth_asm = truth_asm_by_task.get(task_name)
        prior = prior_by_task.get(task_name)

        if truth_asm is None:
            final_results[task_name] = {
                "mode": "truth_disasm_failed",
                "best_idx": meta["best_idx"],
                "best_dist": meta["best_dist"],
                "sorted_indices": meta["sorted_indices"],
                "pred": meta["pred_code"],
                "original_pred": meta["original_pred"],
                "prior": prior,
                "truth_asm": None,
                "pred_asm": None,
                "asm_diff": None,
                "repair_dist": None,
                "dist_improvement": None,
                "repair_accepted": False,
                "compile_error": "truth asm missing after disassembly",
            }
            continue

        pred_code, pred_asm, compile_error = compile_pred_to_asm(
            task_name=task_name,
            pred=meta["pred_code"],
            compiler=compiler,
            config=config,
            tmp_dir=tmp_root,
            suffix="best",
            do_format=do_format,
            do_normalize=do_normalize,
        )

        if compile_error is not None:
            final_results[task_name] = {
                "mode": "compile_failed",
                "best_idx": meta["best_idx"],
                "best_dist": meta["best_dist"],
                "sorted_indices": meta["sorted_indices"],
                "pred": pred_code,
                "original_pred": meta["original_pred"],
                "prior": prior,
                "truth_asm": truth_asm,
                "pred_asm": None,
                "asm_diff": None,
                "repair_dist": None,
                "dist_improvement": None,
                "repair_accepted": False,
                "compile_error": compile_error,
            }
            continue

        asm_diff = gen_diff(truth_asm, pred_asm)

        if asm_diff.strip() == "":
            final_results[task_name] = {
                "mode": "exact_match_after_recompile",
                "best_idx": meta["best_idx"],
                "best_dist": meta["best_dist"],
                "sorted_indices": meta["sorted_indices"],
                "pred": pred_code,
                "original_pred": meta["original_pred"],
                "prior": prior,
                "truth_asm": truth_asm,
                "pred_asm": pred_asm,
                "asm_diff": asm_diff,
                "repair_dist": 0.0,
                "dist_improvement": meta["best_dist"],
                "repair_accepted": False,
                "compile_error": None,
            }
        else:
            prompt = build_repair_prompt(task_name, pred_code, asm_diff, prior=prior)
            repair_prompts.append(prompt)
            repair_meta.append(
                {
                    "task_name": task_name,
                    "best_idx": meta["best_idx"],
                    "best_dist": meta["best_dist"],
                    "sorted_indices": meta["sorted_indices"],
                    "original_pred": meta["original_pred"],
                    "pred_code": pred_code,
                    "prior": prior,
                    "truth_asm": truth_asm,
                    "pred_asm": pred_asm,
                    "asm_diff": asm_diff,
                }
            )

    print(f"Compile-failed repair candidates: {sum(1 for x in final_results.values() if x.get('mode') == 'compile_failed')}")
    print(f"Exact after recompile despite best dist > 0: {sum(1 for x in final_results.values() if x.get('mode') == 'exact_match_after_recompile')}")
    print(f"LLM repair tasks: {len(repair_prompts)}")

    if repair_prompts:
        print("Querying model for repair ...")
        if print_first_prompt:
            print(repair_prompts[0])

        args = [(prompt, "openai_official", model_name) for prompt in repair_prompts]
        outputs = safe_run(parallel, call_llm, args, timeout=timeout)

        print("Compiling repaired outputs and accepting only improved dist ...")

        for meta, out in tqdm(
            list(zip(repair_meta, outputs)),
            total=len(outputs),
            desc="Checking repair",
        ):
            task_name = meta["task_name"]
            repaired = clean_c_code(
                out,
                do_format=do_format,
                do_normalize=do_normalize,
            )

            if repaired is None:
                final_results[task_name] = {
                    "mode": "llm_repair_rejected_missing_output",
                    "best_idx": meta["best_idx"],
                    "best_dist": meta["best_dist"],
                    "sorted_indices": meta["sorted_indices"],
                    "pred": meta["pred_code"],
                    "raw_llm_output": out,
                    "original_pred": meta["original_pred"],
                    "pred_before_repair": meta["pred_code"],
                    "repaired_pred": None,
                    "prior": meta["prior"],
                    "truth_asm": meta["truth_asm"],
                    "pred_asm": meta["pred_asm"],
                    "repaired_asm": None,
                    "asm_diff": meta["asm_diff"],
                    "repair_dist": None,
                    "dist_improvement": None,
                    "repair_accepted": False,
                    "compile_error": "missing repaired output",
                }
                continue

            repaired_code, repaired_asm, repaired_compile_error = compile_pred_to_asm(
                task_name=task_name,
                pred=repaired,
                compiler=compiler,
                config=config,
                tmp_dir=tmp_root,
                suffix="repair",
                do_format=do_format,
                do_normalize=do_normalize,
            )

            if repaired_compile_error is not None:
                final_results[task_name] = {
                    "mode": "llm_repair_rejected_compile_failed",
                    "best_idx": meta["best_idx"],
                    "best_dist": meta["best_dist"],
                    "sorted_indices": meta["sorted_indices"],
                    "pred": meta["pred_code"],
                    "raw_llm_output": out,
                    "original_pred": meta["original_pred"],
                    "pred_before_repair": meta["pred_code"],
                    "repaired_pred": repaired_code,
                    "prior": meta["prior"],
                    "truth_asm": meta["truth_asm"],
                    "pred_asm": meta["pred_asm"],
                    "repaired_asm": None,
                    "asm_diff": meta["asm_diff"],
                    "repair_dist": None,
                    "dist_improvement": None,
                    "repair_accepted": False,
                    "compile_error": repaired_compile_error,
                }
                continue

            repair_dist = calc_asm_dist(meta["truth_asm"], repaired_asm)
            accepted, improvement = should_accept_repair(
                old_dist=meta["best_dist"],
                new_dist=repair_dist,
                eps=improvement_eps,
            )

            if accepted:
                final_pred = repaired_code
                mode = "llm_repair_accepted"
            else:
                final_pred = meta["pred_code"]
                mode = "llm_repair_rejected_not_improved"

            final_results[task_name] = {
                "mode": mode,
                "best_idx": meta["best_idx"],
                "best_dist": meta["best_dist"],
                "sorted_indices": meta["sorted_indices"],
                "pred": final_pred,
                "raw_llm_output": out,
                "original_pred": meta["original_pred"],
                "pred_before_repair": meta["pred_code"],
                "repaired_pred": repaired_code,
                "prior": meta["prior"],
                "truth_asm": meta["truth_asm"],
                "pred_asm": meta["pred_asm"],
                "repaired_asm": repaired_asm,
                "asm_diff": meta["asm_diff"],
                "repair_dist": repair_dist,
                "dist_improvement": improvement,
                "repair_accepted": accepted,
                "compile_error": None,
            }

    # Keep output records sorted by task name for reproducibility.
    final_results = {
        task_name: final_results[task_name]
        for task_name in sorted(final_results.keys())
    }

    os.makedirs(os.path.dirname(out_file) or ".", exist_ok=True)
    with open(out_file, "w") as f:
        json.dump(final_results, f, indent=2)

    print(f"Saved repaired records to {out_file}")

    decompile_path = os.path.join(bench_dir, ".decompile")
    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)

    written = 0
    skipped = 0

    for task_name in sorted(final_results.keys()):
        info = final_results[task_name]
        pred = info.get("pred")

        if pred is None:
            skipped += 1
            continue

        pred = clean_c_code(
            pred,
            do_format=do_format,
            do_normalize=do_normalize,
        )
        if not pred:
            skipped += 1
            continue

        fpath = os.path.join(decompile_path, f"{task_name}.c")
        with open(fpath, "w") as f:
            f.write(pred)
            if not pred.endswith("\n"):
                f.write("\n")

        written += 1

    if not keep_tmp:
        shutil.rmtree(tmp_root, ignore_errors=True)
    else:
        print(f"Kept temporary compiled binaries at {tmp_root}")

    accepted_count = sum(
        1 for x in final_results.values()
        if x.get("repair_accepted") is True
    )
    rejected_count = sum(
        1 for x in final_results.values()
        if str(x.get("mode", "")).startswith("llm_repair_rejected")
    )

    print(f"Accepted repaired outputs: {accepted_count}")
    print(f"Rejected repaired outputs: {rejected_count}")
    print(f"Saved final decompilation files to {decompile_path}")
    print(f"Written: {written}, skipped: {skipped}")
    print(f"Run `python eval.py` under {bench_dir} for evaluation.")


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-i",
        "--in_file",
        type=str,
        required=True,
        help="Input JSON file containing preds and dists. Candidates are sorted by dists.",
    )

    parser.add_argument(
        "-b",
        "--bench",
        type=str,
        default="human_eval",
        help="Benchmark name under ../../benchmarks/.",
    )

    parser.add_argument(
        "--bench_dir",
        type=str,
        default=None,
        help="Benchmark directory. If provided, overrides --bench.",
    )

    parser.add_argument(
        "-n",
        "--name",
        type=str,
        default="gpt-5.4",
        help="LLM model name.",
    )

    parser.add_argument(
        "-o",
        "--out_file",
        type=str,
        default=None,
        help="Output repaired JSON file.",
    )

    parser.add_argument(
        "-p",
        "--parallel",
        type=int,
        default=64,
        help="Number of parallel LLM calls.",
    )

    parser.add_argument(
        "--timeout",
        type=int,
        default=60 * 4,
        help="Timeout for each LLM call in seconds.",
    )

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=None,
        help="Number of parallel workers for truth binary disassembly.",
    )

    parser.add_argument(
        "--disasm-chunksize",
        type=int,
        default=1,
        help="chunksize for ProcessPoolExecutor disassembly.",
    )

    parser.add_argument(
        "--improvement-eps",
        type=float,
        default=DIST_EPS,
        help="Accept repaired code only if best_dist - repair_dist > this value.",
    )

    parser.add_argument(
        "--print-first-prompt",
        action="store_true",
        help="Print the first repair prompt for debugging.",
    )

    parser.add_argument(
        "--no-prior",
        action="store_true",
        help="Do not include Ghidra pseudo-code priors in repair prompts.",
    )

    parser.add_argument(
        "--keep-tmp",
        action="store_true",
        help="Keep temporary compiled pred binaries under benchmark .repair_tmp_binary.",
    )

    parser.add_argument(
        "--no-format",
        action="store_true",
        help="Disable format_c_code before compile/write.",
    )

    parser.add_argument(
        "--no-normalize",
        action="store_true",
        help="Disable normalize_c_code before compile/write.",
    )

    args = parser.parse_args()
    print(args)

    if args.bench_dir is not None:
        bench_dir = args.bench_dir
    else:
        bench_dir = f"../../benchmarks/{args.bench}"

    repair_records(
        in_file=args.in_file,
        bench_dir=bench_dir,
        model_name=args.name,
        out_file=args.out_file,
        repeat=1,
        parallel=args.parallel,
        timeout=args.timeout,
        jobs=args.jobs,
        disasm_chunksize=args.disasm_chunksize,
        keep_tmp=args.keep_tmp,
        do_format=not args.no_format,
        do_normalize=not args.no_normalize,
        improvement_eps=args.improvement_eps,
        print_first_prompt=args.print_first_prompt,
        use_prior=not args.no_prior,
    )


if __name__ == "__main__":
    main()
