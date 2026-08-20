import time
from collections import deque
from concurrent.futures import ProcessPoolExecutor, as_completed

from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.synth.synthesizer import Synthesizer
from pdec.utils import edit_dist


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
    config = Config()
    config.from_str(job["config"])

    compiler = Compiler()
    synthesizer = Synthesizer(seed=job.get("seed", 1234))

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
        # A compile-failing Stage-1 seed still has useful source structure.
        # Let source-level rules attempt to make it compilable. Neural/LLM
        # refinement can start after a rule produces an assembly diff.
        best_dist = 1.0

    timed_out = False
    seen = {seed_code}
    rules_applied = []
    frontier = deque([
        {
            "code": seed_code,
            "asm": best_asm,
            "dist": best_dist,
            "rules": [],
        }
    ])

    # Keep equal-distance states as stepping stones.  At -O2 many source-level
    # equivalents compile to the same normalized distance, but a second rewrite
    # from that shape can expose a materially different CFG.  Worse states are
    # still rejected and max_steps remains a hard compile budget.
    while frontier and steps_done < job["max_steps"] and best_dist > 0:
        if time.time() - started_at > job["timeout_s"]:
            timed_out = True
            break

        state = frontier.popleft()
        if state["dist"] > best_dist + 1e-12:
            continue
        remaining = job["max_steps"] - steps_done
        candidates = synthesizer.rewrite_candidates(
            state["code"],
            limit=min(job["candidates_per_round"], remaining),
            target_asm=job["target_asm"],
            pred_asm=state["asm"],
        )
        candidates = [
            (rule, code)
            for rule, code in candidates
            if code not in seen
        ]
        if not candidates:
            break

        for rule, mutated in candidates:
            if steps_done >= job["max_steps"]:
                break
            if time.time() - started_at > job["timeout_s"]:
                timed_out = True
                break
            seen.add(mutated)
            steps_done += 1
            pred_asm, distance = _compile_and_dist(
                mutated,
                job["target_asm"],
                compiler,
                config,
            )
            if pred_asm is None or distance > best_dist + 1e-12:
                continue
            path = state["rules"] + [rule]
            next_state = {
                "code": mutated,
                "asm": pred_asm,
                "dist": distance,
                "rules": path,
            }
            frontier.append(next_state)
            if distance < best_dist or best_asm is None:
                best_code = mutated
                best_asm = pred_asm
                best_dist = distance
                rules_applied = path

    return {
        "name": job["name"],
        "seed_index": job.get("seed_index", 0),
        "best_pred": best_code,
        "best_pred_asm": best_asm,
        "best_dist": best_dist,
        "time_spent": time.time() - started_at,
        "timed_out": timed_out,
        "steps_done": steps_done,
        "rules_applied": rules_applied,
    }


class SynthRepairer:
    """Rule-based repair over live ``DecompilerInstance`` objects."""

    def __init__(self, instances, seed=1234, pass_probs=None):
        self.instances = instances
        self.seed = seed
        # Retain these arguments for API compatibility. The search is now
        # deterministic and has exactly one semantics-preserving pass.
        self.pass_probs = pass_probs

    def _build_jobs(
        self,
        topk,
        max_steps,
        timeout_s,
        candidates_per_round,
        seed_map=None,
    ):
        jobs = []
        original_dists = {}
        missing_configs = []

        for name, instance in self.instances.items():
            # Exact-match tasks need no refinement.  This check remains here
            # even when a caller supplies a stale seed_map containing them.
            if instance.solved:
                continue

            seed_codes = (
                [seed["code"] for seed in seed_map.get(name, [])]
                if seed_map is not None
                else instance.get_topk_codes(topk)
            )
            if not seed_codes:
                continue

            config = instance.best_config
            if config is None:
                missing_configs.append(name)
                continue

            _, original_dist = instance.find_best()
            original_dists[name] = original_dist
            for index, seed_code in enumerate(seed_codes):
                jobs.append(
                    {
                        "name": name,
                        "seed_index": index,
                        "target_asm": instance.asm,
                        "seed_code": seed_code,
                        "config": config.to_str(),
                        "max_steps": max_steps,
                        "timeout_s": timeout_s,
                        "candidates_per_round": candidates_per_round,
                        # Separate top-k seeds while keeping every run fully
                        # reproducible under SynthRepairer's public seed.
                        "seed": self.seed + index,
                    }
                )

        if missing_configs:
            print(
                f"[WARN] skipped synth repair for {len(missing_configs)} "
                "tasks without a selected compiler config."
            )

        return jobs, original_dists

    def _parallel_search(self, jobs, num_workers):
        results = []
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
                results.append(result)

        return results

    def apply(
        self,
        topk=5,
        num_workers=None,
        max_steps=128,
        timeout_s=300,
        candidates_per_round=32,
        seed_map=None,
    ):
        jobs, original_dists = self._build_jobs(
            topk=topk,
            max_steps=max_steps,
            timeout_s=timeout_s,
            candidates_per_round=candidates_per_round,
            seed_map=seed_map,
        )
        if not jobs:
            print("[INFO] no unsolved candidates for synth repair.")
            return []

        results = self._parallel_search(jobs, num_workers)
        touched_names = set()

        for result in results:
            name = result["name"]
            old_dist = original_dists[name]
            if seed_map is not None:
                old_dist = seed_map[name][result["seed_index"]]["dist"]
            new_dist = result["best_dist"]
            # A compiler re-run can differ minutely from the rounded distance
            # stored in old JSON files. Never accept an unchanged seed merely
            # because of that rounding; a real rewrite must have been selected.
            old_asm = None
            if seed_map is not None:
                old_asm = seed_map[name][result["seed_index"]]["asm"]
            accepted = bool(result["rules_applied"]) and (
                new_dist < old_dist
                or (old_asm is None and result["best_pred_asm"] is not None)
            )
            if accepted:
                self.instances[name].add_serialized_record(
                    pred=result["best_pred"],
                    pred_asm=result["best_pred_asm"],
                    dist=new_dist,
                )
                touched_names.add(name)
                if seed_map is not None:
                    seed_map[name][result["seed_index"]] = {
                        "code": result["best_pred"],
                        "asm": result["best_pred_asm"],
                        "dist": new_dist,
                    }
        # A better individual seed is not necessarily a better task result.
        # Report improvement only when the task's global best distance moved.
        improved_names = []
        solved_names = []
        for name in sorted(touched_names):
            _, new_best_dist = self.instances[name].find_best()
            old_best_dist = original_dists[name]
            if new_best_dist < old_best_dist:
                improved_names.append(name)
                if old_best_dist != 0 and new_best_dist == 0:
                    solved_names.append(name)
        print(
            f"[INFO] synth repair improved {len(improved_names)} tasks: "
            f"{improved_names}; solved {len(solved_names)} tasks."
        )
        return improved_names
