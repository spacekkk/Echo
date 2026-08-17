import math
import time
import random
import re

from pdec.compiler import compile_codes
from pdec.configs import Config, cc_info, canonical_compiler_name


class ConfigSynthesizer:
    def __init__(
        self,
        instances: dict,
        seed: int = 1234,
        extended_configs=None,
        known_config=None,
    ):
        """
        instances: Dict[str, DecompilerInstance]
        """
        self.instances = instances
        self.rng = random.Random(seed)
        self.extended_configs = list(extended_configs or [])
        self.known_config = self._clone_config(known_config)
        self.search_space = self._collapse_search_space(
            self._build_search_space(self.extended_configs),
            self.known_config,
        )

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
        flags = getattr(cfg, "flags", None)
        if flags is None:
            return Config(
                compiler=getattr(cfg, "compiler", None),
                flags=None,
            )
        return self._make_config(
            getattr(cfg, "compiler", None),
            flags,
        )

    def _coerce_config(self, value):
        if isinstance(value, Config):
            return self._clone_config(value)
        if isinstance(value, str):
            cfg = Config()
            cfg.from_str(value)
            return cfg
        if isinstance(value, dict):
            return self._make_config(value["compiler"], value["flags"])
        if isinstance(value, (tuple, list)) and len(value) == 2:
            return self._make_config(value[0], value[1])
        raise TypeError(
            "extended configs must be Config, config strings, "
            "(compiler, flags) pairs, or mappings"
        )

    def _build_search_space(self, extended_configs):
        configs = []
        for cc_type, info in cc_info.items():
            flag_groups = info["basic_flags"] + info["common_flags"]
            for compiler in info["compilers"]:
                for flags in flag_groups:
                    configs.append(self._make_config(compiler, flags))
        configs.extend(self._coerce_config(x) for x in extended_configs)
        return self._dedup_configs(configs)

    def _collapse_search_space(self, search_space, known_config):
        """Collapse every known config dimension during initialization."""
        if known_config is None:
            return search_space

        known_compiler = getattr(known_config, "compiler", None)
        known_flags = getattr(known_config, "flags", None)
        known_flags_key = tuple(known_flags) if known_flags is not None else None
        collapsed = [
            config for config in search_space
            if (known_compiler is None or config.compiler == known_compiler)
            and (
                known_flags_key is None
                or tuple(config.flags or []) == known_flags_key
            )
        ]

        # A complete known config is authoritative even when its flags were
        # supplied outside compilers.py's default search space.
        if not collapsed and known_compiler is not None and known_flags is not None:
            collapsed = [self._clone_config(known_config)]
        return self._dedup_configs(collapsed)

    def _compiler_position(self, compiler):
        match = re.fullmatch(r"(gcc|clang)-(\d+)", compiler or "")
        if match is None:
            return None, None
        return match.group(1), int(match.group(2))

    def _config_distance(self, left, right):
        """Distance used both for projection and mutation weighting."""
        if self._config_key(left) == self._config_key(right):
            return 0.0

        left_type, left_version = self._compiler_position(
            canonical_compiler_name(getattr(left, "compiler", ""))
        )
        right_type, right_version = self._compiler_position(
            canonical_compiler_name(getattr(right, "compiler", ""))
        )
        if left_type is None or right_type is None:
            compiler_distance = 2.0
        elif left_type != right_type:
            compiler_distance = 2.0
        else:
            compiler_distance = min(abs(left_version - right_version) / 10, 1.0)

        left_flags = set(getattr(left, "flags", []) or [])
        right_flags = set(getattr(right, "flags", []) or [])
        union = left_flags | right_flags
        flag_distance = (
            len(left_flags ^ right_flags) / len(union) if union else 0.0
        )
        return compiler_distance + flag_distance

    def _nearest_space_config(self, config):
        if config is None or not self.search_space:
            return None
        return self._clone_config(min(
            self.search_space,
            key=lambda candidate: (
                self._config_distance(config, candidate),
                self._config_key(candidate),
            ),
        ))

    def _mutate_config(self, config, excluded_keys=None):
        excluded_keys = set(excluded_keys or ())
        current_key = self._config_key(config)
        candidates = [
            candidate for candidate in self.search_space
            if self._config_key(candidate) != current_key
            and self._config_key(candidate) not in excluded_keys
        ]
        if not candidates:
            return None
        # Nearby configurations receive more probability while every legal
        # unseen configuration remains reachable.
        weights = [
            1.0 / (1.0 + self._config_distance(config, candidate)) ** 2
            for candidate in candidates
        ]
        return self._clone_config(self.rng.choices(
            candidates, weights=weights, k=1,
        )[0])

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
            configs = self._dedup_configs(
                self._nearest_space_config(cfg)
                for cfg in instance.get_topk_configs(topk)
            )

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

        # Evolve each retained top config exactly once. Mutation samples from
        # the legal global space, weighted toward similar configurations.
        for parent in parent_configs:
            if len(pool) >= budget:
                break
            child = self._mutate_config(
                parent,
                excluded_keys=historical_seen | pool_keys,
            )
            if child is None:
                continue
            key = self._config_key(child)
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
