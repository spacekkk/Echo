import argparse
import json
import os
import random
import shutil
import logging
import time
import warnings
import shlex
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor, as_completed

from tqdm import tqdm

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.disassembler import DisAssembler
from pdec.synth.synthesizer import Synthesizer
from pdec.utils import edit_dist


# ---------------------------------------------------------------------------
# Environment-based compiler config
# ---------------------------------------------------------------------------

DEFAULT_CC = os.environ.get("DEFAULT_CC", "gcc-12")
DEFAULT_CC_FLAG = os.environ.get("DEFAULT_CC_FLAG", "-O3")
DEFAULT_CC_FLAGS = shlex.split(DEFAULT_CC_FLAG)


def make_config():
    return Config(
        compiler=DEFAULT_CC,
        flags=DEFAULT_CC_FLAGS,
    )


def normalize_probs(prob_dict):
    prob_dict = {k: float(v) for k, v in prob_dict.items() if float(v) > 0}
    total = sum(prob_dict.values())
    if total <= 0:
        raise ValueError("All mutation probabilities are zero.")
    return {k: v / total for k, v in prob_dict.items()}


def weighted_choice(prob_dict, rng):
    names = list(prob_dict.keys())
    weights = list(prob_dict.values())
    return rng.choices(names, weights=weights, k=1)[0]


def load_records(fpath):
    with open(fpath, "r", encoding="utf-8") as f:
        return json.load(f)


def compile_and_dist(code, gt_asm, compiler, config):
    try:
        pred_asm = compiler.apply(code, config)
    except Exception:
        return None, float("inf")

    if pred_asm is None:
        return None, float("inf")

    dist = 0 if pred_asm == gt_asm else edit_dist(gt_asm, pred_asm)
    return pred_asm, dist


def _disasm_one(args):
    bench_name, task_name, fallback_gt_asm = args

    bin_path = os.path.join("../../benchmarks", bench_name, f".binary/{task_name}.o")
    if not os.path.exists(bin_path):
        return task_name, fallback_gt_asm, f"binary not found for {task_name}: {bin_path}"

    disasm = DisAssembler()
    try:
        asm = disasm.apply(bin_path)
        return task_name, asm, None
    except Exception as e:
        return task_name, fallback_gt_asm, repr(e)


def refresh_gt_asms(original_datas, bench_name, num_workers=None, chunksize=1):
    tasks = [
        (bench_name, task_name, item.get("gt_asm"))
        for task_name, item in original_datas.items()
    ]

    refreshed = {}
    errors = {}

    with ProcessPoolExecutor(max_workers=num_workers) as ex:
        for task_name, asm, err in tqdm(
            ex.map(_disasm_one, tasks, chunksize=chunksize),
            total=len(tasks),
            desc="Refreshing gt_asm",
        ):
            refreshed[task_name] = asm
            if err is not None:
                errors[task_name] = err

    if errors:
        print(f"[WARN] {len(errors)} gt disassembly failures:")
        for task_name, err in errors.items():
            print(f"  - {task_name}: {err}")

    return refreshed


def build_seed_jobs(original_datas, refreshed_gt_asms, topk, pass_probs, max_steps, timeout_s, rng_seed):
    jobs = []
    ori_info = {}

    for name, item in original_datas.items():
        gt_asm = refreshed_gt_asms.get(name)
        preds = item.get("preds", [])
        dists = item.get("dists", [])

        if gt_asm is None:
            continue
        if not preds or len(preds) != len(dists):
            continue

        pred_infos = sorted(zip(preds, dists), key=lambda x: x[1])
        sorted_preds = [x[0] for x in pred_infos]
        sorted_dists = [x[1] for x in pred_infos]

        ori_best_pred = sorted_preds[0]
        ori_dist = sorted_dists[0]

        ori_info[name] = {
            "ori_best": ori_best_pred,
            "ori_dist": ori_dist,
        }

        if ori_dist == 0:
            continue

        seed_codes = sorted_preds[:topk]

        for i, seed_code in enumerate(seed_codes):
            seed_rng = None if rng_seed is None else (
                rng_seed + abs(hash((name, i))) % 10**9
            )

            jobs.append({
                "name": name,
                "gt_asm": gt_asm,
                "seed_code": seed_code,
                "all_records": sorted_preds,
                "pass_probs": pass_probs,
                "max_steps": max_steps,
                "timeout_s": timeout_s,
                "rng_seed": seed_rng,
            })

    return jobs, ori_info


def search_one_seed(job):
    name = job["name"]
    gt_asm = job["gt_asm"]
    seed_code = job["seed_code"]
    all_records = job["all_records"]
    pass_probs = job["pass_probs"]
    max_steps = job["max_steps"]
    timeout_s = job["timeout_s"]
    rng_seed = job["rng_seed"]

    rng = random.Random(rng_seed)

    compiler = Compiler()
    config = make_config()

    synthesizer = Synthesizer()
    synthesizer.analyze_donors(all_records)

    start_time = time.time()

    def timed_out():
        return (time.time() - start_time) > timeout_s

    seed_asm, seed_dist = compile_and_dist(seed_code, gt_asm, compiler, config)

    if seed_asm is None:
        return {
            "name": name,
            "best_pred": seed_code,
            "best_pred_asm": None,
            "best_dist": float("inf"),
            "time_spent": time.time() - start_time,
            "timed_out": False,
            "steps_done": 0,
        }

    cur_best_pred = seed_code
    cur_best_asm = seed_asm
    cur_best_dist = seed_dist
    steps_done = 0

    for _ in range(max_steps):
        if cur_best_dist == 0:
            break

        if timed_out():
            return {
                "name": name,
                "best_pred": cur_best_pred,
                "best_pred_asm": cur_best_asm,
                "best_dist": cur_best_dist,
                "time_spent": time.time() - start_time,
                "timed_out": True,
                "steps_done": steps_done,
            }

        pass_name = weighted_choice(pass_probs, rng)
        fpass = getattr(synthesizer, pass_name, None)

        if fpass is None:
            continue

        try:
            mutated = fpass(cur_best_pred)
        except Exception:
            continue

        steps_done += 1

        if not mutated or mutated == cur_best_pred:
            continue

        pred_asm, dist = compile_and_dist(mutated, gt_asm, compiler, config)

        if pred_asm is None:
            continue

        if dist < cur_best_dist:
            cur_best_pred = mutated
            cur_best_asm = pred_asm
            cur_best_dist = dist

    return {
        "name": name,
        "best_pred": cur_best_pred,
        "best_pred_asm": cur_best_asm,
        "best_dist": cur_best_dist,
        "time_spent": time.time() - start_time,
        "timed_out": False,
        "steps_done": steps_done,
    }


def parallel_search(jobs, num_workers):
    grouped = defaultdict(list)

    with ProcessPoolExecutor(max_workers=num_workers) as executor:
        futures = [executor.submit(search_one_seed, job) for job in jobs]

        for future in tqdm(as_completed(futures), total=len(futures), desc="Search"):
            result = future.result()
            grouped[result["name"]].append(result)

    merged = {}

    for name, results in grouped.items():
        best = min(results, key=lambda x: x["best_dist"])

        merged[name] = {
            "name": name,
            "best_pred": best["best_pred"],
            "best_pred_asm": best["best_pred_asm"],
            "best_dist": best["best_dist"],
            "time_spent": sum(x["time_spent"] for x in results),
            "steps_done": sum(x["steps_done"] for x in results),
            "num_seeds": len(results),
            "num_timeout_seeds": sum(1 for x in results if x.get("timed_out", False)),
            "timed_out": any(x.get("timed_out", False) for x in results),
        }

    return merged


def build_synth_json(original_datas, refreshed_gt_asms, results):
    new_datas = {}

    for name, item in original_datas.items():
        gt_asm = refreshed_gt_asms.get(name, item.get("gt_asm"))
        preds = item.get("preds", [])
        dists = item.get("dists", [])

        if len(preds) != len(dists):
            preds, dists = [], []

        pred_infos = sorted(zip(preds, dists), key=lambda x: x[1])

        merged_preds = []
        merged_dists = []
        seen = set()

        if (
            name in results
            and results[name]["best_pred"] is not None
            and results[name]["best_dist"] == 0
        ):
            best_pred = results[name]["best_pred"]
            best_dist = results[name]["best_dist"]

            if best_pred not in seen:
                merged_preds.append(best_pred)
                merged_dists.append(best_dist)
                seen.add(best_pred)

        for pred, dist in pred_infos:
            if pred in seen:
                continue

            merged_preds.append(pred)
            merged_dists.append(dist)
            seen.add(pred)

        new_datas[name] = {
            "gt_asm": gt_asm,
            "preds": merged_preds,
            "dists": merged_dists,
        }

    return new_datas


def write_decompile_outputs(bench_name, synth_datas):
    bench_dir = f"../../benchmarks/{bench_name}"
    decompile_path = os.path.join(bench_dir, ".decompile")

    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)

    os.makedirs(decompile_path, exist_ok=True)

    for task_name, item in synth_datas.items():
        preds = item.get("preds", [])

        if not preds:
            continue

        pred = preds[0]

        if pred is None:
            continue

        out_path = os.path.join(decompile_path, f"{task_name}.c")

        with open(out_path, "w", encoding="utf-8") as f:
            f.write(pred)

    print(f"Updated decompiled outputs in: {decompile_path}")


def parse_args():
    parser = argparse.ArgumentParser()

    parser.add_argument("-b", "--bench_name", type=str, default="human_eval")
    parser.add_argument("--fpath", type=str, default=None)

    parser.add_argument("-j", "--jobs", type=int, default=os.cpu_count())
    parser.add_argument("-k", "--topk", type=int, default=5)

    parser.add_argument("--max_steps", type=int, default=800)
    parser.add_argument("--timeout", type=int, default=300, help="Per-seed timeout in seconds")
    parser.add_argument("--rng_seed", type=int, default=1234)

    parser.add_argument("--p_branch_structure", type=float, default=0.1)
    parser.add_argument("--p_branch_condition", type=float, default=0.4)
    parser.add_argument("--p_const", type=float, default=0.4)
    parser.add_argument("--p_shuffle", type=float, default=0.1)
    parser.add_argument("--p_loop", type=float, default=0.1)
    parser.add_argument("--p_var_assign", type=float, default=0.2)
    parser.add_argument("--p_peephole", type=float, default=0.0)

    return parser.parse_args()


def main():
    args = parse_args()

    print(f"[config] DEFAULT_CC      = {DEFAULT_CC}")
    print(f"[config] DEFAULT_CC_FLAG = {DEFAULT_CC_FLAG}")
    print(f"[config] parsed flags    = {DEFAULT_CC_FLAGS}")
    print(f"[config] jobs            = {args.jobs}")

    if args.fpath is None:
        fpath = f"records/{args.bench_name}_pdec-nd_10_10_pdec-nr_2_10_repair.json"
    else:
        fpath = args.fpath

    original_datas = load_records(fpath)

    pass_probs = normalize_probs({
        "branch_structure_mutation": args.p_branch_structure,
        "branch_condition_mutation": args.p_branch_condition,
        "loop_mutation": args.p_loop,
        "peephole_mutation": args.p_peephole,
        "variable_assignment_mutation": args.p_var_assign,
        "mutate_constant": args.p_const,
        "shuffle_inblock": args.p_shuffle,
    })

    refreshed_gt_asms = refresh_gt_asms(
        original_datas=original_datas,
        bench_name=args.bench_name,
        num_workers=args.jobs,
    )

    jobs, ori_info = build_seed_jobs(
        original_datas=original_datas,
        refreshed_gt_asms=refreshed_gt_asms,
        topk=args.topk,
        pass_probs=pass_probs,
        max_steps=args.max_steps,
        timeout_s=args.timeout,
        rng_seed=args.rng_seed,
    )

    results = parallel_search(jobs, num_workers=args.jobs) if jobs else {}

    solved_tasks = []

    for name, result in results.items():
        ori_dist = ori_info[name]["ori_dist"]
        improved = result["best_dist"] < ori_dist
        solved = result["best_dist"] == 0

        if improved:
            print("Discovered new best")
            print(name)
            print([result["best_dist"], ori_dist])

        if solved:
            solved_tasks.append(name)

        print(
            f"{name} | Time spent: {result['time_spent']:.4f}s | "
            f"Seeds: {result['num_seeds']} | "
            f"Timeout seeds: {result['num_timeout_seeds']} | "
            f"Steps: {result['steps_done']} | "
            f"Best dist: {result['best_dist']}"
        )

    print("Solved tasks:")
    print(solved_tasks)

    synth_datas = build_synth_json(
        original_datas=original_datas,
        refreshed_gt_asms=refreshed_gt_asms,
        results=results,
    )

    base, ext = os.path.splitext(fpath)
    synth_fpath = f"{base}_synth.json"

    with open(synth_fpath, "w", encoding="utf-8") as f:
        json.dump(synth_datas, f, indent=2)

    print(f"Saved synthesized results to: {synth_fpath}")

    write_decompile_outputs(args.bench_name, synth_datas)


if __name__ == "__main__":
    main()