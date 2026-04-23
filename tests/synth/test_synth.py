import argparse
import os
import json
import time
import shutil
from collections import defaultdict
from tqdm import tqdm
from multiprocessing import Pool, cpu_count
from concurrent.futures import ProcessPoolExecutor, as_completed

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.synth.analyze import *
from pdec.synth.synthesizer import Synthesizer


def _worker(args):
    bench_name, name, item = args
    if not item:
        return None

    preds = item.get("preds", [])
    dists = item.get("dists", [])
    gt_asm = item.get("gt_asm", None)

    if gt_asm is None:
        return None

    if len(preds) == 0 or len(preds) != len(dists):
        return None

    pred_infos = list(zip(preds, dists))
    pred_infos.sort(key=lambda x: x[1])

    sorted_preds = [x[0] for x in pred_infos]
    sorted_dists = [x[1] for x in pred_infos]

    best_code = sorted_preds[0]

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])

    try:
        best_pred_asm = compiler.apply(best_code, config)
        if best_pred_asm is None:
            return None
    except Exception:
        return None

    best_dist = 0 if best_pred_asm == gt_asm else edit_dist(gt_asm, best_pred_asm)

    return [
        name,
        gt_asm,
        sorted_preds,
        sorted_dists,
        best_code,
        best_pred_asm,
        best_dist,
    ]


def preprocess(bench_name, fpath, nproc=None, chunksize=4):
    fname = os.path.basename(fpath)
    assert bench_name in fname

    with open(fpath, "r") as f:
        datas = json.load(f)

    tasks = [(bench_name, name, item) for name, item in datas.items()]

    if nproc is None:
        nproc = min(max(1, cpu_count() - 1), 8)

    results = []
    with Pool(processes=nproc) as pool:
        for r in tqdm(
            pool.imap_unordered(_worker, tasks, chunksize=chunksize),
            total=len(tasks)
        ):
            if r is not None:
                results.append(r)

    return results, datas


def search_one_seed(args):
    name, gt_asm, seed_code, all_records, pass_steps, timeout_s = args

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])
    synthesizer = Synthesizer()
    synthesizer.analyze_donors(all_records)

    start_time = time.time()

    def timed_out():
        return (time.time() - start_time) > timeout_s

    seed_asm = compiler.apply(seed_code, config)
    if seed_asm is None:
        return {
            "name": name,
            "best_pred": seed_code,
            "best_pred_asm": None,
            "best_dist": float("inf"),
            "time_spent": time.time() - start_time,
            "timed_out": False,
        }

    cur_best_pred = seed_code
    cur_best_asm = seed_asm
    cur_best_dist = 0 if seed_asm == gt_asm else edit_dist(gt_asm, seed_asm)

    if cur_best_dist != 0:
        for pass_name, steps in pass_steps.items():
            fpass = getattr(synthesizer, pass_name)
            for _ in range(steps):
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
                    }

                mutated = fpass(cur_best_pred)
                if not mutated or mutated == cur_best_pred:
                    continue

                pred_asm = compiler.apply(mutated, config)
                if pred_asm is None:
                    continue

                dist = 0 if pred_asm == gt_asm else edit_dist(gt_asm, pred_asm)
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
    }


def parallel_search_seed_groups(seed_groups, records_map, pass_steps=None, jobs=None, timeout_s=300):
    if pass_steps is None:
        pass_steps = {
            "if_structure_mutation": 20,
            "if_condition_mutation": 30,
            "mutate_constant": 80,
            "shuffle_inblock": 80,
        }

    if jobs is None:
        jobs = os.cpu_count()

    jobs_list = []
    for name, gt_asm, seed_codes in seed_groups:
        all_records = records_map[name]
        for seed_code in seed_codes:
            jobs_list.append((name, gt_asm, seed_code, all_records, pass_steps, timeout_s))

    grouped = defaultdict(list)

    with ProcessPoolExecutor(max_workers=jobs) as executor:
        futures = [executor.submit(search_one_seed, job) for job in jobs_list]
        for future in tqdm(as_completed(futures), total=len(futures)):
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
            "num_seeds": len(results),
            "num_timeout_seeds": sum(1 for x in results if x.get("timed_out", False)),
            "timed_out": any(x.get("timed_out", False) for x in results),
        }

    return merged


def build_synth_json(original_datas, results):
    """
    Build a new JSON object without recompiling all preds.
    """
    new_datas = {}

    for name, item in original_datas.items():
        gt_asm = item.get("gt_asm")
        preds = item.get("preds", [])
        dists = item.get("dists", [])

        if len(preds) != len(dists):
            preds, dists = [], []

        pred_infos = list(zip(preds, dists))
        pred_infos.sort(key=lambda x: x[1])

        sorted_preds = [x[0] for x in pred_infos]
        sorted_dists = [x[1] for x in pred_infos]

        merged_preds = []
        merged_dists = []
        seen = set()

        if name in results and results[name]["best_pred"] is not None:
            best_pred = results[name]["best_pred"]
            best_dist = results[name]["best_dist"]
            if best_pred not in seen:
                merged_preds.append(best_pred)
                merged_dists.append(best_dist)
                seen.add(best_pred)

        for pred, dist in zip(sorted_preds, sorted_dists):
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


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench_name", type=str, default="human_eval")
    parser.add_argument("-j", "--jobs", type=int, default=os.cpu_count())
    parser.add_argument("-k", "--topk", type=int, default=5)
    parser.add_argument("--nproc", type=int, default=None)
    parser.add_argument("--chunksize", type=int, default=4)
    parser.add_argument("--if_structure_steps", type=int, default=50)
    parser.add_argument("--if_condition_steps", type=int, default=50)
    parser.add_argument("--const_steps", type=int, default=200)
    parser.add_argument("--shuffle_steps", type=int, default=100)
    parser.add_argument("--timeout", type=int, default=300, help="Per-seed timeout in seconds")
    parser.add_argument("--fpath", type=str, default=None)
    args = parser.parse_args()

    if args.fpath is None:
        fpath = f"records/{args.bench_name}_pdec-nd_10_10_pdec-nr_2_15_repair.json"
    else:
        fpath = args.fpath

    datas, original_datas = preprocess(
        args.bench_name,
        fpath,
        nproc=args.nproc,
        chunksize=args.chunksize,
    )

    pass_steps = {
        "if_structure_mutation": args.if_structure_steps,
        "if_condition_mutation": args.if_condition_steps,
        "mutate_constant": args.const_steps,
        "shuffle_inblock": args.shuffle_steps,
    }

    seed_groups = []
    records_map = {}
    ori_info = {}

    for name, gt_asm, records, record_dists, best_pred, best_pred_asm, best_dist in datas:
        ori_dist = best_dist
        if ori_dist == 0:
            continue

        seed_codes = records[:args.topk]
        if not seed_codes:
            continue

        seed_groups.append((name, gt_asm, seed_codes))
        records_map[name] = records
        ori_info[name] = {
            "ori_best": best_pred,
            "ori_best_asm": best_pred_asm,
            "ori_dist": ori_dist,
        }

    results = parallel_search_seed_groups(
        seed_groups=seed_groups,
        records_map=records_map,
        pass_steps=pass_steps,
        jobs=args.jobs,
        timeout_s=args.timeout,
    )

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
            f"Timeout seeds: {result.get('num_timeout_seeds', 0)} | "
            f"Best dist: {result['best_dist']}"
        )

    print("Solved tasks:")
    print(solved_tasks)

    synth_datas = build_synth_json(original_datas, results)

    base, ext = os.path.splitext(fpath)
    synth_fpath = f"{base}_synth.json"

    with open(synth_fpath, "w") as f:
        json.dump(synth_datas, f, indent=2)

    print(f"Saved synthesized results to: {synth_fpath}")

    bench_dir = f"../../benchmarks/{args.bench_name}"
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
        with open(out_path, "w") as f:
            f.write(pred)

    print(f"Updated decompiled outputs in: {decompile_path}")