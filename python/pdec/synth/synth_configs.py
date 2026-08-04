import math
import time
import random

from pdec.compiler import compile_codes
from pdec.configs import Config


class ConfigSynthesizer:
    def __init__(self, instances: dict, seed: int = 1234):
        """
        instances: Dict[str, DecompilerInstance]
        """
        self.instances = instances
        self.rng = random.Random(seed)

    def _config_key(self, config):
        if config is None:
            return None
        compiler = getattr(config, "compiler", None)
        flags = tuple(getattr(config, "flags", []) or [])
        return (compiler, flags)

    def _dedup_configs(self, configs):
        uniq = {}
        for cfg in configs:
            if cfg is None:
                continue
            uniq[self._config_key(cfg)] = cfg
        return list(uniq.values())

    def _make_config(self, compiler, flags):
        cfg = Config()
        cfg.compiler = compiler
        cfg.flags = list(flags)
        return cfg

    def _clone_config(self, cfg):
        if cfg is None:
            return None
        return self._make_config(
            getattr(cfg, "compiler", None),
            list(getattr(cfg, "flags", []) or []),
        )

    def _random_config_from_parents(self, a, b):
        """
        Constraints:
        - compiler is chosen from parent compilers
        - flags are chosen as a whole from one parent
        - no internal crossover on flags
        - no new flags are introduced
        """
        if a is None and b is None:
            return None
        if a is None:
            return self._clone_config(b)
        if b is None:
            return self._clone_config(a)

        a_comp = getattr(a, "compiler", None)
        b_comp = getattr(b, "compiler", None)
        a_flags = list(getattr(a, "flags", []) or [])
        b_flags = list(getattr(b, "flags", []) or [])

        compiler_choices = [x for x in [a_comp, b_comp] if x is not None]
        if len(compiler_choices) == 0:
            return None
        compiler = self.rng.choice(compiler_choices)

        flags = list(self.rng.choice([a_flags, b_flags]))
        return self._make_config(compiler, flags)

    def _collect_task_candidates(self, topk=5):
        """
        Return:
            task_data[name] = {
                "codes": top-k codes,
                "configs": top-k configs,
                "seen": set(config_keys already compiled in synthesis)
            }

        Skip tasks already solved in the main decompiler stage.
        """
        task_data = {}

        for name, instance in self.instances.items():
            if instance.solved:
                continue
            if len(instance.code_order) == 0:
                continue

            codes = instance.get_topk_codes(topk)
            configs = self._dedup_configs(instance.get_topk_configs(topk))

            if len(codes) == 0 or len(configs) == 0:
                continue

            task_data[name] = {
                "codes": codes,
                "configs": configs,
                "seen": set(),
            }

        return task_data

    def _score_task_config_pool_batch(self, task_data):
        """
        For a given task, a config is scored by the best score it can achieve
        on that task's selected top-k codes:
            score(config) = max_code (1 - dist)

        Different tasks are batched together into one compile_codes call,
        but pairings remain task-local.
        """
        compile_inputs = []
        meta = []
        seen_jobs = set()

        for name, data in task_data.items():
            instance = self.instances[name]
            codes = data["codes"]
            configs = data["configs"]

            for cfg in configs:
                cfg_key = self._config_key(cfg)
                for code in codes:
                    if code is None:
                        continue

                    job_key = (name, code, cfg_key)
                    if job_key in seen_jobs:
                        continue
                    seen_jobs.add(job_key)

                    compile_inputs.append((instance.asm, code, cfg))
                    meta.append((name, cfg_key))

        if len(compile_inputs) == 0:
            return {}

        s = time.time()
        samples = compile_codes(compile_inputs)
        e = time.time()
        print(
            f"[INFO] compile_codes in score_task_config_pool: "
            f"{len(compile_inputs)} jobs, time {e - s:.4f}s"
        )

        best_scores = {}
        for sample, (name, cfg_key) in zip(samples, meta):
            if sample is None:
                continue
            score = 1 - sample.dist
            key = (name, cfg_key)
            if key not in best_scores or score > best_scores[key]:
                best_scores[key] = score

        return best_scores

    def _expand_from_local_pool(self, kept_configs, parent_configs, seen_keys, budget):
        """
        Keep kept_configs, and only use seen_keys to block NEW children.
        Parents come only from the SAME task.
        """
        kept_configs = self._dedup_configs(kept_configs)
        parent_configs = self._dedup_configs(parent_configs)

        pool = list(kept_configs)
        pool_keys = set(self._config_key(cfg) for cfg in pool if cfg is not None)
        historical_seen = set(seen_keys)

        if len(pool) >= budget:
            return pool[:budget]

        if len(parent_configs) == 0:
            return pool[:budget]

        trials = 0
        max_trials = max(100, budget * 50)

        while len(pool) < budget and trials < max_trials:
            trials += 1

            if len(parent_configs) == 1:
                a = parent_configs[0]
                b = parent_configs[0]
            else:
                a, b = self.rng.sample(parent_configs, 2)

            child = self._random_config_from_parents(a, b)
            if child is None:
                continue

            key = self._config_key(child)
            if key is None:
                continue

            if key in pool_keys:
                continue

            if key in historical_seen:
                continue

            pool.append(child)
            pool_keys.add(key)

        return pool[:budget]

    def _next_round_task_data(self, task_data, keep, budget):
        best_scores = self._score_task_config_pool_batch(task_data)

        new_task_data = {}
        for name, data in task_data.items():
            configs = data["configs"]
            codes = data["codes"]
            seen = set(data["seen"])

            ranked = []
            for cfg in configs:
                cfg_key = self._config_key(cfg)
                score = best_scores.get((name, cfg_key), -math.inf)
                ranked.append((cfg, score))

            ranked.sort(key=lambda x: -x[1])
            kept = [cfg for cfg, _ in ranked[:min(keep, len(ranked))]]
            if len(kept) == 0:
                kept = configs[:min(len(configs), keep)]

            for cfg in configs:
                key = self._config_key(cfg)
                if key is not None:
                    seen.add(key)

            expanded = self._expand_from_local_pool(
                kept_configs=kept,
                parent_configs=kept,
                seen_keys=seen,
                budget=budget,
            )

            new_task_data[name] = {
                "codes": codes,
                "configs": expanded,
                "seen": seen,
            }

        return new_task_data

    def _select_best_config_per_task(self, task_data):
        best_scores = self._score_task_config_pool_batch(task_data)

        best_configs = {}
        for name, data in task_data.items():
            best_cfg = None
            best_score = -math.inf

            for cfg in data["configs"]:
                cfg_key = self._config_key(cfg)
                score = best_scores.get((name, cfg_key), -math.inf)
                if score > best_score:
                    best_score = score
                    best_cfg = cfg

            best_configs[name] = best_cfg

        return best_configs

    def synthesize(self, topk=5, rounds=3, keep=8, budget=20):
        if keep > budget:
            keep = budget

        task_data = self._collect_task_candidates(topk=topk)

        if len(task_data) == 0:
            print("[INFO] no unsolved task has enough code/config candidates for synthesis.")
            return None

        for name in task_data:
            task_data[name]["configs"] = self._expand_from_local_pool(
                kept_configs=task_data[name]["configs"],
                parent_configs=task_data[name]["configs"],
                seen_keys=task_data[name]["seen"],
                budget=budget,
            )

        total_cfgs = sum(len(x["configs"]) for x in task_data.values())
        total_seen = sum(len(x["seen"]) for x in task_data.values())
        print(
            f"[INFO] config synthesis starts with "
            f"{len(task_data)} unsolved tasks, "
            f"{total_cfgs} task-local configs, "
            f"{total_seen} explored configs."
        )

        for r in range(rounds):
            task_data = self._next_round_task_data(
                task_data,
                keep=keep,
                budget=budget,
            )
            total_cfgs = sum(len(x["configs"]) for x in task_data.values())
            total_seen = sum(len(x["seen"]) for x in task_data.values())
            print(
                f"[INFO] config synthesis round {r}: "
                f"{total_cfgs} task-local configs "
                f"(budget <= {budget} per task), "
                f"{total_seen} explored configs so far"
            )

        best_configs = self._select_best_config_per_task(task_data)

        if len(best_configs) == 0:
            print("[INFO] config synthesis failed to find valid configs.")
            return None

        for name in task_data.keys():
            best_configs.setdefault(name, None)

        return best_configs
