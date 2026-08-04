import random
import time
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor, as_completed

from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.synth.synthesizer import Synthesizer
from pdec.utils import edit_dist


DEFAULT_PASS_PROBS = {
    "branch_structure_mutation": 0.1,
    "branch_condition_mutation": 0.4,
    "loop_mutation": 0.1,
    "peephole_mutation": 0.0,
    "variable_assignment_mutation": 0.2,
    "mutate_constant": 0.4,
    "shuffle_inblock": 0.1,
}


def _normalize_probs(prob_dict):
    probabilities = {
        name: float(value)
        for name, value in prob_dict.items()
        if float(value) > 0
    }
    total = sum(probabilities.values())
    if total <= 0:
        raise ValueError("All mutation probabilities are zero.")
    return {
        name: value / total
        for name, value in probabilities.items()
    }


def _compile_and_dist(code, target_asm, compiler, config):
    try:
        pred_asm = compiler.apply(code, config)
    except Exception:
        return None, float("inf")

    if pred_asm is None:
        return None, float("inf")

    distance = (
        0
        if pred_asm == target_asm
        else edit_dist(target_asm, pred_asm)
    )
    return pred_asm, distance


def _search_one_seed(job):
    rng = random.Random(job["rng_seed"])
    config = Config()
    config.from_str(job["config"])

    compiler = Compiler()
    synthesizer = Synthesizer()
    synthesizer.analyze_donors(job["donor_codes"])

    started_at = time.time()
    seed_code = job["seed_code"]
    best_code = seed_code
    best_asm, best_dist = _compile_and_dist(
        seed_code,
        job["target_asm"],
        compiler,
        config,
    )
    steps_done = 0

    if best_asm is None:
        return {
            "name": job["name"],
            "best_pred": seed_code,
            "best_pred_asm": None,
            "best_dist": float("inf"),
            "time_spent": time.time() - started_at,
            "timed_out": False,
            "steps_done": 0,
        }

    timed_out = False
    pass_names = list(job["pass_probs"])
    pass_weights = list(job["pass_probs"].values())

    for _ in range(job["max_steps"]):
        if best_dist == 0:
            break
        if time.time() - started_at > job["timeout_s"]:
            timed_out = True
            break

        pass_name = rng.choices(
            pass_names,
            weights=pass_weights,
            k=1,
        )[0]
        mutation_pass = getattr(synthesizer, pass_name, None)
        if mutation_pass is None:
            continue

        try:
            mutated = mutation_pass(best_code)
        except Exception:
            continue

        steps_done += 1
        if not mutated or mutated == best_code:
            continue

        pred_asm, distance = _compile_and_dist(
            mutated,
            job["target_asm"],
            compiler,
            config,
        )
        if pred_asm is not None and distance < best_dist:
            best_code = mutated
            best_asm = pred_asm
            best_dist = distance

    return {
        "name": job["name"],
        "best_pred": best_code,
        "best_pred_asm": best_asm,
        "best_dist": best_dist,
        "time_spent": time.time() - started_at,
        "timed_out": timed_out,
        "steps_done": steps_done,
    }


class SynthRepairer:
    """Rule-based repair over live ``DecompilerInstance`` objects."""

    def __init__(self, instances, seed=1234, pass_probs=None):
        self.instances = instances
        self.seed = seed
        self.pass_probs = _normalize_probs(
            pass_probs or DEFAULT_PASS_PROBS
        )

    def _build_jobs(self, topk, max_steps, timeout_s):
        jobs = []
        original_dists = {}

        for name, instance in self.instances.items():
            if instance.solved:
                continue

            seed_codes = instance.get_topk_codes(topk)
            if not seed_codes:
                continue

            config = instance.best_config
            if config is None:
                raise ValueError(
                    f"No selected best_config for synth task {name!r}"
                )

            _, original_dist = instance.find_best()
            original_dists[name] = original_dist
            donor_codes = instance.get_topk_codes(
                len(instance.code_order)
            )

            for index, seed_code in enumerate(seed_codes):
                job_seed = None
                if self.seed is not None:
                    job_seed = (
                        self.seed
                        + abs(hash((name, index))) % 10**9
                    )

                jobs.append(
                    {
                        "name": name,
                        "target_asm": instance.asm,
                        "seed_code": seed_code,
                        "donor_codes": donor_codes,
                        "config": config.to_str(),
                        "pass_probs": self.pass_probs,
                        "max_steps": max_steps,
                        "timeout_s": timeout_s,
                        "rng_seed": job_seed,
                    }
                )

        return jobs, original_dists

    def _parallel_search(self, jobs, num_workers):
        grouped = defaultdict(list)
        with ProcessPoolExecutor(
            max_workers=num_workers
        ) as executor:
            futures = [
                executor.submit(_search_one_seed, job)
                for job in jobs
            ]
            for future in tqdm(
                as_completed(futures),
                total=len(futures),
                desc="Synth repair",
            ):
                result = future.result()
                grouped[result["name"]].append(result)

        return {
            name: min(results, key=lambda item: item["best_dist"])
            for name, results in grouped.items()
        }

    def apply(
        self,
        topk=5,
        num_workers=None,
        max_steps=800,
        timeout_s=300,
    ):
        jobs, original_dists = self._build_jobs(
            topk=topk,
            max_steps=max_steps,
            timeout_s=timeout_s,
        )
        if not jobs:
            print("[INFO] no unsolved candidates for synth repair.")
            return {}

        results = self._parallel_search(jobs, num_workers)
        improved = 0
        solved = 0

        for name, result in results.items():
            old_dist = original_dists[name]
            new_dist = result["best_dist"]
            if new_dist < old_dist:
                self.instances[name].add_serialized_record(
                    pred=result["best_pred"],
                    pred_asm=result["best_pred_asm"],
                    dist=new_dist,
                )
                improved += 1
                if new_dist == 0:
                    solved += 1

            print(
                f"{name} | {old_dist} -> {new_dist} | "
                f"time {result['time_spent']:.4f}s | "
                f"steps {result['steps_done']} | "
                f"timeout {result['timed_out']}"
            )

        print(
            f"[INFO] synth repair improved {improved} tasks "
            f"and solved {solved} tasks."
        )
        return results
