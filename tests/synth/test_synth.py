import argparse
import os
import json
import time
import shutil
from collections import defaultdict
from tqdm import tqdm
from multiprocessing import cpu_count
from concurrent.futures import ProcessPoolExecutor, as_completed

from pdec.configs import Config
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.synth.analyze import *
from pdec.synth.synthesizer import Synthesizer


def _preprocess_one(args):
    """
    Worker for preprocess.
    Create local compiler/disassembler in each process to avoid shared-state issues.
    """
    bench_name, name, records = args
    if not records:
        return name, None, "empty records"

    best_code = records[0]

    compiler = Compiler()
    disasm = compiler.disassembler
    config = Config(compiler="gcc-12", flags=["-O3"])

    try:
        path = f"../../benchmarks/{bench_name}/.binary/"
        gt_asm = disasm.apply(os.path.join(path, name + ".o"))
        best_pred_asm = compiler.apply(best_code, config)
        if best_pred_asm is None:
            return name, None, "best_pred compile failed"
        return name, [name, gt_asm, records, best_code, best_pred_asm], None
    except Exception as e:
        return name, None, repr(e)


def preprocess(bench_name, fpath, nproc=None, chunksize=1):
    """
    Parallel preprocess while preserving task coverage.
    """
    fname = fpath.split("/")[-1]
    assert bench_name in fname

    with open(fpath, "r") as f:
        datas = json.load(f)

    tasks = [(bench_name, name, records) for name, records in datas.items()]

    if nproc is None:
        nproc = min(max(1, cpu_count() - 1), 8)

    results = []
    errors = {}

    with ProcessPoolExecutor(max_workers=nproc) as ex:
        for name, result, err in tqdm(
            ex.map(_preprocess_one, tasks, chunksize=chunksize),
            total=len(tasks),
            desc="Preprocessing",
        ):
            if err is not None:
                errors[name] = err
            elif result is not None:
                results.append(result)

    if errors:
        print(f"[WARN] {len(errors)} preprocess failures:")
        for name, err in errors.items():
            print(f"  - {name}: {err}")

    return results


def search_one_seed(args):
    name, gt_asm, seed_code, all_records, pass_steps = args

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])
    synthesizer = Synthesizer()
    synthesizer.analyze_donors(all_records)

    s = time.time()

    seed_asm = compiler.apply(seed_code, config)
    if seed_asm is None:
        return {
            "name": name,
            "best_pred": seed_code,
            "best_pred_asm": None,
            "best_dist": float("inf"),
            "time_spent": time.time() - s,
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
        "time_spent": time.time() - s,
    }


def parallel_search_seed_groups(seed_groups, records_map, pass_steps=None, jobs=None):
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
            jobs_list.append((name, gt_asm, seed_code, all_records, pass_steps))

    grouped = defaultdict(list)

    with ProcessPoolExecutor(max_workers=jobs) as executor:
        futures = [executor.submit(search_one_seed, job) for job in jobs_list]
        for future in tqdm(as_completed(futures), total=len(futures), desc="Searching seeds"):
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
        }

    return merged


def save_final_decompile(bench_name, final_preds):
    """
    Save final best predictions to ../../benchmarks/{bench_name}/.decompile
    """
    bench_dir = f"../../benchmarks/{bench_name}"
    decompile_path = os.path.join(bench_dir, ".decompile")

    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)
    os.makedirs(decompile_path, exist_ok=True)

    saved = 0
    for task_name, pred in final_preds.items():
        if pred is None:
            continue
        fpath = os.path.join(decompile_path, f"{task_name}.c")
        with open(fpath, "w") as f:
            f.write(pred)
        saved += 1

    print(f"Saved {saved} final best predictions to {decompile_path}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-b", "--bench_name", type=str, default="human_eval")
    parser.add_argument("-j", "--jobs", type=int, default=os.cpu_count())
    parser.add_argument("-k", "--topk", type=int, default=5)
    parser.add_argument("--if_structure_steps", type=int, default=20)
    parser.add_argument("--if_condition_steps", type=int, default=40)
    parser.add_argument("--const_steps", type=int, default=80)
    parser.add_argument("--shuffle_steps", type=int, default=40)
    args = parser.parse_args()

    fpath = "pdec_decompiled/%s_pdec-1.3b_10.json" % args.bench_name
    datas = preprocess(args.bench_name, fpath, nproc=args.jobs)

    pass_steps = {
        "if_structure_mutation": args.if_structure_steps,
        "if_condition_mutation": args.if_condition_steps,
        "mutate_constant": args.const_steps,
        "shuffle_inblock": args.shuffle_steps,
    }

    seed_groups = []
    records_map = {}
    ori_info = {}
    final_preds = {}

    for name, gt_asm, records, best_pred, best_pred_asm in datas:
        ori_dist = 0 if gt_asm == best_pred_asm else edit_dist(gt_asm, best_pred_asm)

        records_map[name] = records
        ori_info[name] = {
            "ori_best": best_pred,
            "ori_best_asm": best_pred_asm,
            "ori_dist": ori_dist,
        }

        # default final output = original best
        final_preds[name] = best_pred

        if ori_dist == 0:
            continue

        seed_codes = records[:args.topk]
        if not seed_codes:
            continue

        seed_groups.append((name, gt_asm, seed_codes))

    results = parallel_search_seed_groups(
        seed_groups=seed_groups,
        records_map=records_map,
        pass_steps=pass_steps,
        jobs=args.jobs,
    ) if seed_groups else {}

    solved_tasks = []

    for name, result in results.items():
        ori_dist = ori_info[name]["ori_dist"]
        improved = result["best_dist"] < ori_dist
        solved = result["best_dist"] == 0

        if improved:
            print("Discovered new best")
            print(name)
            print([result["best_dist"], ori_dist])
            final_preds[name] = result["best_pred"]
        else:
            final_preds[name] = ori_info[name]["ori_best"]

        if solved:
            solved_tasks.append(name)

        print(f"{name} | Time spent: {result['time_spent']:.4f}s | Seeds: {result['num_seeds']}")

    save_final_decompile(args.bench_name, final_preds)

    print("Solved tasks:")
    print(solved_tasks)