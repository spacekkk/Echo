import os
import time
import json
import math
import re
import shutil
import warnings

warnings.simplefilter(action="ignore", category=FutureWarning)
warnings.filterwarnings("ignore", category=FutureWarning, module="torch.cuda")

os.environ["TOKENIZERS_PARALLELISM"] = "false"

from pdec.compiler import *
from pdec.utils import *
from pdec.configs import *
from pdec.model import PDecModel
from pdec.synth.repair import SynthRepairer
from pdec.synth.synth_configs import ConfigSynthesizer


def contains_inline_asm(code: str) -> bool:
    """Return whether C/C++ source contains an inline-assembly construct."""
    if not code:
        return False

    # Ignore comments and literals so examples such as "asm(...)" in a
    # comment/string do not reject an otherwise valid prediction.
    scrubbed = re.sub(
        r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
        " ",
        code,
        flags=re.DOTALL,
    )
    return re.search(
        r"\b(?:__asm__|__asm)\b|"
        r"\basm\b\s*(?:(?:volatile|goto)\b\s*)*[({]",
        scrubbed,
    ) is not None


def filter_inline_asm_predictions(names, codes):
    """Replace inline-assembly predictions with None, preserving alignment."""
    assert len(names) == len(codes)
    filtered = []
    rejected = []
    for name, code in zip(names, codes):
        if contains_inline_asm(code):
            filtered.append(None)
            rejected.append(name)
        else:
            filtered.append(code)

    if rejected:
        print(
            f"[WARN] rejected {len(rejected)} inline-asm predictions "
            f"across {len(set(rejected))} tasks."
        )
    return filtered


class Decompiler:
    def __init__(
        self,
        server: str = "http://localhost:8000",
        model_name: str = "pdec-1.3b-sft",
        n_gpus: int = 1,
        save_dir: str = ".tmp",
        model=None,
    ):
        self.server = server
        self.model_name = model_name
        self.n_gpus = n_gpus

        if model is not None:
            self.model = model
        elif server != None:
            self.model = PDecModel(server, model_name, n_gpus)
        else:
            self.model = None


        self.save_dir = save_dir
        if os.path.exists(save_dir):
            shutil.rmtree(save_dir)
        os.makedirs(save_dir, exist_ok=True)

        self.topk = 5
        self.known_config = None
        self.instances = {}

    def set_tasks(self, task_names: list, asms: list, config: Config = None):
        assert len(task_names) == len(asms)

        self.instances = {}
        for name, asm in zip(task_names, asms):
            self.instances[name] = DecompilerInstance(name, asm)

        self.known_config = config

        if self.known_config is not None:
            for instance in self.instances.values():
                instance.best_config = self.known_config

        print("Num instances            :", len(self.instances))
        print("Save dir                 :", self.save_dir)
        print("Config                   :", self.known_config)

    def calc_metrics(self, k: int = None):
        if len(self.instances) == 0:
            return 0.0, math.inf

        matches = 0
        dists = []

        for _, instance in self.instances.items():
            _, dist = instance.find_best(k)
            if dist == 0:
                matches += 1
            if math.isfinite(dist):
                dists.append(dist)

        avg_dist = sum(dists) / len(dists) if dists else math.inf
        return matches / len(self.instances), avg_dist

    def print_stage_summary(self, label: str, improved: int = 0):
        match_rate, avg_dist = self.calc_metrics()
        print(
            f"[SUMMARY] {label}: match_rate={match_rate:.2%}, "
            f"avg_edit_dist={avg_dist:.4f}, improved={improved}"
        )

    def save(self):
        infos = []
        for _, instance in self.instances.items():
            infos.append(instance.gen_info())

        with open(os.path.join(self.save_dir, "records.json"), "w") as f:
            json.dump(infos, f, indent=2)

    def _infer_configs_from_codes(self, codes):
        configs = []
        for code in codes:
            if code is None:
                configs.append(None)
                continue

            configs.append(infer_or_sample_config(code))
        return configs

    def _get_instance_compile_config(self, instance):
        if self.known_config is not None:
            return self.known_config
        if instance.best_config is not None:
            return instance.best_config
        return None

    def compile_and_record(self, names, codes, configs=None):
        assert len(names) == len(codes)
        codes = filter_inline_asm_predictions(names, codes)

        if configs is None:
            configs = []
            for name, code in zip(names, codes):
                if code is None:
                    configs.append(None)
                    continue

                cfg = self._get_instance_compile_config(self.instances[name])
                if cfg is None:
                    cfg = self._infer_configs_from_codes([code])[0]
                configs.append(cfg)

        assert len(configs) == len(codes)

        compile_inputs = []
        valid_names = []

        for idx in range(len(names)):
            code = codes[idx]
            config = configs[idx]
            if code is None or config is None:
                continue

            compile_inputs.append(
                (self.instances[names[idx]].asm, code, config)
            )
            valid_names.append(names[idx])

        if len(compile_inputs) == 0:
            return

        samples = compile_codes(compile_inputs)

        for name, sample in zip(valid_names, samples):
            if sample is None:
                continue
            self.instances[name].add_sample(sample)

    def predict_codes(self, prompts: list, temperature = 0.8):
        s = time.time()
        responses = self.model.predict(prompts, temperature = temperature)
        print("Predict code time :", time.time() - s)
        return responses

    def _recompile_instances_with_best_configs(self, best_configs: dict):
        names = []
        codes = []
        configs = []

        for name, instance in self.instances.items():
            best_config = best_configs.get(name, None)
            for code in instance.code_order:
                names.append(name)
                codes.append(code)
                configs.append(best_config)

        self.compile_and_record(names, codes, configs)

        for name, instance in self.instances.items():
            instance.best_config = best_configs.get(name, None)

    def run_config_synthesis(self, topk: int = 5, rounds: int = 3, keep: int = 8):
        synthesizer = ConfigSynthesizer(self.instances)
        best_configs = synthesizer.synthesize(
            topk=topk,
            rounds=rounds,
            keep=keep,
        )

        if best_configs is None:
            print("[INFO] config synthesis failed.")
            return

        self._recompile_instances_with_best_configs(best_configs)

        solved = 0
        for name, instance in self.instances.items():
            best_config = best_configs.get(name, None)
            if best_config is not None:
                solved += 1
            print(f"[INFO] best synthesized config for {name}: {best_config}")

        print(f"[INFO] per-task config synthesis finished for {solved} tasks.")
        print(self.calc_metrics())

    def finalize_configs_and_strip_code(self):
        """Lock per-task configs, strip config comments, and rescore code."""
        for name, instance in self.instances.items():
            config = self._get_instance_compile_config(instance)
            if config is None:
                top_configs = instance.get_topk_configs(1)
                config = top_configs[0] if top_configs else None
            if config is None:
                raise ValueError(
                    f"No finalized compiler config for task {name!r}"
                )
            instance.best_config = config

            stripped_codes = []
            seen = set()
            for code in instance.code_order:
                stripped = rm_config(code)
                if stripped in seen or contains_inline_asm(stripped):
                    continue
                seen.add(stripped)
                stripped_codes.append(stripped)

            replacement = DecompilerInstance(name, instance.asm)
            replacement.best_config = config
            self.instances[name] = replacement
            if stripped_codes:
                self.compile_and_record(
                    [name] * len(stripped_codes),
                    stripped_codes,
                    [config] * len(stripped_codes),
                )

        # Configs are task-local after synthesis.  A globally known config is
        # retained only when it was explicitly supplied at set_tasks().
        print("[INFO] finalized configs and removed inline config comments.")
        print(self.calc_metrics())

    def _run_with_model(self, model, callback, **kwargs):
        previous_model = self.model
        previous_name = self.model_name
        try:
            self.model = model
            model_name = getattr(model, "model_name", None)
            if model_name is not None:
                self.model_name = model_name
            return callback(**kwargs)
        finally:
            self.model = previous_model
            self.model_name = previous_name

    def apply_refinement_pipeline(
        self,
        initial_rounds: int = 1,
        rule_neural_rounds: int = 1,
        llm_rounds: int = 1,
        initial_repeats: int = 1,
        neural_repair_repeats: int = 1,
        llm_repair_repeats: int = 1,
        topk: int = 5,
        neural_model=None,
        llm_model=None,
        initial_model=None,
        initial_is_llm: bool = False,
        num_workers: int = None,
        rule_max_steps: int = 128,
        rule_timeout_s: int = 300,
        rule_candidates_per_round: int = 32,
        synth_topk: int = 5,
        synth_rounds: int = 3,
        synth_keep: int = 8,
        seed: int = 1234,
    ):
        """Run the three-stage decompilation/refinement workflow.

        Stage 1 performs initial decompilation and finalizes compiler configs.
        Stage 2 repeats rule then neural refinement.  Stage 3 repeats rule,
        neural, then LLM refinement.  If Stage 1 itself uses an LLM, later
        rounds use LLM refinement only, as there is no separate neural model.
        """
        for value, label in [
            (initial_rounds, "initial_rounds"),
            (rule_neural_rounds, "rule_neural_rounds"),
            (llm_rounds, "llm_rounds"),
        ]:
            if value < 0:
                raise ValueError(f"{label} must be zero or greater")
        if initial_rounds == 0:
            raise ValueError("initial_rounds must be at least one")

        initial_model = initial_model or self.model
        neural_model = neural_model or self.model
        if initial_model is None:
            raise ValueError("initial_model is required")
        if llm_rounds and llm_model is None:
            raise ValueError("llm_model is required when llm_rounds > 0")

        print("=== Stage 1: initial decompilation ===")
        self._run_with_model(
            initial_model,
            self.apply_neural_decompile,
            n_repeats=initial_repeats,
            rounds=initial_rounds,
            synth_topk=synth_topk,
            synth_rounds=synth_rounds,
            synth_keep=synth_keep,
        )
        self.finalize_configs_and_strip_code()
        self.print_stage_summary("Phase 1 complete")
        seed_map = self.build_seed_map(k=topk)
        print(
            f"[INFO] froze {sum(len(seeds) for seeds in seed_map.values())} "
            f"Stage-1 seeds across {len(seed_map)} tasks; later stages keep "
            "one independent best result per seed."
        )

        if initial_is_llm:
            if rule_neural_rounds:
                print(
                    "[INFO] Stage 1 used an LLM; skipping rule/neural-only "
                    "rounds."
                )
            print("=== Stage 3: LLM-only refinement ===")
            for round_index in range(llm_rounds):
                print(f"--- LLM refinement round {round_index + 1}/{llm_rounds} ---")
                improved = self._run_with_model(
                    llm_model,
                    self.apply_seed_repair,
                    seed_map=seed_map,
                    n_repeats=llm_repair_repeats,
                    include_target_asm=True,
                    fix_compile_errors=True,
                )
                self.print_stage_summary(
                    f"Phase 3 round {round_index + 1} LLM", improved or 0
                )
            self.save()
            return

        print("=== Stage 2: rule + neural refinement ===")
        for round_index in range(rule_neural_rounds):
            print(
                f"--- rule/neural round {round_index + 1}/"
                f"{rule_neural_rounds} ---"
            )
            improved = self.apply_synth_repair(
                topk=topk,
                seed_map=seed_map,
                num_workers=num_workers,
                max_steps=rule_max_steps,
                timeout_s=rule_timeout_s,
                seed=seed + round_index,
                candidates_per_round=rule_candidates_per_round,
            )
            self.print_stage_summary(
                f"Phase 2 round {round_index + 1} rule", improved
            )
            improved = self._run_with_model(
                neural_model,
                self.apply_seed_repair,
                seed_map=seed_map,
                n_repeats=neural_repair_repeats,
                include_target_asm=False,
            )
            self.print_stage_summary(
                f"Phase 2 round {round_index + 1} neural", improved or 0
            )

        print("=== Stage 3: rule + neural + LLM refinement ===")
        for round_index in range(llm_rounds):
            print(f"--- full refinement round {round_index + 1}/{llm_rounds} ---")
            improved = self.apply_synth_repair(
                topk=topk,
                seed_map=seed_map,
                num_workers=num_workers,
                max_steps=rule_max_steps,
                timeout_s=rule_timeout_s,
                seed=seed + rule_neural_rounds + round_index,
                candidates_per_round=rule_candidates_per_round,
            )
            self.print_stage_summary(
                f"Phase 3 round {round_index + 1} rule", improved
            )
            improved = self._run_with_model(
                neural_model,
                self.apply_seed_repair,
                seed_map=seed_map,
                n_repeats=neural_repair_repeats,
                include_target_asm=False,
            )
            self.print_stage_summary(
                f"Phase 3 round {round_index + 1} neural", improved or 0
            )
            improved = self._run_with_model(
                llm_model,
                self.apply_seed_repair,
                seed_map=seed_map,
                n_repeats=llm_repair_repeats,
                include_target_asm=True,
                fix_compile_errors=True,
            )
            self.print_stage_summary(
                f"Phase 3 round {round_index + 1} LLM", improved or 0
            )
        self.save()

    def apply_neural_decompile(
        self,
        n_repeats: int = 1,
        rounds: int = 1,
        nproc: int = 32,
        synth_topk: int = 5,
        synth_rounds: int = 3,
        synth_keep: int = 8,
        temperature: float = 0.8,
    ):
        for r in range(rounds):
            names = []
            asms = []
            s = time.time()

            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                names += [name] * n_repeats
                asms += [instance.asm] * n_repeats

            if len(names) == 0:
                print(f"[INFO] all tasks solved before nd round {r}.")
                break

            prompt_config = (
                self.known_config.to_str()
                if self.known_config is not None
                else None
            )
            prompts = [
                self.model.gen_prompt(
                    simplify_asm(x),
                    config=prompt_config,
                )
                for x in asms
            ]
            print("Num to predict ", len(prompts))
            codes = self.predict_codes(prompts, temperature = temperature)

            if self.known_config is not None:
                self.compile_and_record(names, codes, [self.known_config] * len(codes))
            else:
                configs = self._infer_configs_from_codes(codes)
                self.compile_and_record(names, codes, configs)

            e = time.time()
            print(f"=== neural decompile round: {r}, time {e - s:.4f}")
            print(self.calc_metrics())

        if self.known_config is not None:
            for instance in self.instances.values():
                instance.best_config = self.known_config
        else:
            self.run_config_synthesis(
                topk=synth_topk,
                rounds=synth_rounds,
                keep=synth_keep,
            )

        self.save()
    
    def apply_external(self, names_, prompts_, config, n_repeats, rounds, temperature):
        assert len(prompts_) == n_repeats * len(self.instances)
        for r in range(rounds):
            names = []
            asms = []
            prompts = []
            s = time.time()

            for name, prompt in zip(names_, prompts_):
                instance = self.instances[name]
                if instance.solved:
                    continue
                names += [name]
                asms += [instance.asm]
                prompts += [prompt]

            if len(names) == 0:
                print(f"[INFO] all tasks solved before nd round {r}.")
                break

            print("Num to repair ", len(prompts))
            codes = self.predict_codes(prompts, temperature = temperature)

            self.compile_and_record(names, codes, [config] * len(codes))

            e = time.time()
            print(f"=== neural decompile round: {r}, time {e - s:.4f}")
            print(self.calc_metrics())

        for instance in self.instances.values():
            instance.best_config = config

        self.save()


    def build_repair_topk_map(self, k: int = 5):
        topk_map = {}
        for key, instance in self.instances.items():
            if instance.solved:
                continue
            pairs = instance.get_topk_pairs(k)
            if len(pairs) > 0:
                topk_map[key] = pairs
        return topk_map

    def build_seed_map(self, k: int = 5):
        """Freeze the Stage-1 top-k as independent refinement trajectories."""
        seed_map = {}
        for name, instance in self.instances.items():
            seeds = []
            for code in instance.get_topk_codes(k):
                pred_asm = instance.code2asm.get(code)
                compile_error = None
                if pred_asm is None:
                    try:
                        instance.compiler.apply(
                            code,
                            self._get_instance_compile_config(instance),
                            raise_on_error=True,
                        )
                    except CompilationError as exc:
                        compile_error = "\n".join(
                            part for part in [
                                f"{exc.stage}: {exc}", exc.stderr, exc.stdout,
                            ] if part
                        )[-12000:]
                seeds.append({
                    "code": code,
                    "asm": pred_asm,
                    "dist": 1 - instance.code_score[code],
                    "compile_error": compile_error,
                })
            if seeds:
                seed_map[name] = seeds
        return seed_map

    def apply_seed_repair(
        self,
        seed_map,
        n_repeats=1,
        include_target_asm=False,
        fix_compile_errors=False,
    ):
        """Repair each frozen seed and retain only that seed's best result."""
        names = []
        seed_indexes = []
        prompts = []
        configs = []
        for name, seeds in seed_map.items():
            instance = self.instances[name]
            cfg = self._get_instance_compile_config(instance)
            if cfg is None:
                continue
            for seed_index, current in enumerate(seeds):
                if current["dist"] == 0:
                    continue
                if current["asm"] is None and not fix_compile_errors:
                    # Neural/LLM repair requires an assembly diff. Rule repair
                    # still gets a chance to turn this seed into compilable C.
                    continue
                diff = "" if current["asm"] is None else gen_diff(
                    simplify_asm(instance.asm), simplify_asm(current["asm"]),
                )
                target_asm = (
                    simplify_asm(instance.asm)
                    if include_target_asm else None
                )
                for _ in range(n_repeats):
                    names.append(name)
                    seed_indexes.append(seed_index)
                    configs.append(cfg)
                    if current["asm"] is None:
                        prompts.append(self.model.gen_compile_fix_prompt(
                            current["code"], current.get("compile_error") or
                            "The program failed to compile.",
                        ))
                    elif include_target_asm:
                        prompts.append(self.model.gen_repair_prompt(
                            current["code"], diff, target_asm=target_asm,
                        ))
                    else:
                        prompts.append(self.model.gen_repair_prompt(
                            current["code"], diff,
                        ))

        if not prompts:
            print("[INFO] no unsolved seed trajectories to repair.")
            return 0

        print(f"[INFO] repairing {len(prompts)} candidates across "
              f"{sum(len(seeds) for seeds in seed_map.values())} seeds.")
        codes = self.predict_codes(prompts)
        codes = [rm_config(code) if code is not None else None for code in codes]
        codes = filter_inline_asm_predictions(names, codes)
        compile_inputs = []
        metadata = []
        for name, seed_index, code, cfg in zip(
            names, seed_indexes, codes, configs
        ):
            if code is None:
                continue
            compile_inputs.append((self.instances[name].asm, code, cfg))
            metadata.append((name, seed_index, code))

        samples = compile_codes(compile_inputs) if compile_inputs else []
        improved = 0
        for (name, seed_index, code), sample in zip(metadata, samples):
            if sample is None:
                continue
            self.instances[name].add_sample(sample)
            current = seed_map[name][seed_index]
            if (
                sample.dist < current["dist"]
                or (current["asm"] is None and sample.asm is not None)
            ):
                seed_map[name][seed_index] = {
                    "code": code,
                    "asm": sample.asm,
                    "dist": sample.dist,
                    "compile_error": None,
                }
                improved += 1
        print(f"[INFO] seed repair improved {improved} trajectories.")
        self.save()
        return improved

    def apply_neural_repair(
        self,
        topk: int = 5,
        n_repeats: int = 1,
        rounds: int = 1,
        nproc: int = 32,
        topk_map: dict = None,
        strip_config: bool = True,
        include_target_asm: bool = False,
    ):
        if topk_map is None:
            topk_map = self.build_repair_topk_map(k=topk)

        for r in range(rounds):
            names = []
            preds = []
            diffs = []
            configs = []
            s = time.time()

            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                if name not in topk_map:
                    continue

                cfg = self._get_instance_compile_config(instance)
                if cfg is None:
                    continue

                for pred, pred_asm in topk_map[name]:
                    names += [name] * n_repeats
                    preds += [pred] * n_repeats
                    diffs += [gen_diff(simplify_asm(instance.asm), simplify_asm(pred_asm))] * n_repeats
                    configs += [cfg] * n_repeats

            if len(names) == 0:
                print(f"[INFO] no repair candidates before repair round {r}.")
                break

            prompt_preds = [
                rm_config(pred) if strip_config else pred
                for pred in preds
            ]
            if include_target_asm:
                prompts = [
                    self.model.gen_repair_prompt(
                        pred,
                        diff,
                        target_asm=simplify_asm(
                            self.instances[name].asm
                        ),
                    )
                    for name, pred, diff in zip(
                        names,
                        prompt_preds,
                        diffs,
                    )
                ]
            else:
                prompts = [
                    self.model.gen_repair_prompt(pred, diff)
                    for pred, diff in zip(prompt_preds, diffs)
                ]
            codes = self.predict_codes(prompts)
            if strip_config:
                codes = [
                    rm_config(code) if code is not None else None
                    for code in codes
                ]
            self.compile_and_record(names, codes, configs)

            topk_map = self.build_repair_topk_map(k=topk)

            e = time.time()
            print(f"=== neural repair round: {r}, time {e - s:.4f}")
            print(self.calc_metrics())

        self.save()

    def apply_synth_repair(
        self,
        topk: int = 5,
        num_workers: int = None,
        max_steps: int = 128,
        timeout_s: int = 300,
        seed: int = 1234,
        pass_probs: dict = None,
        candidates_per_round: int = 32,
        seed_map: dict = None,
    ):
        repairer = SynthRepairer(
            self.instances,
            seed=seed,
            pass_probs=pass_probs,
        )
        results = repairer.apply(
            topk=topk,
            num_workers=num_workers,
            max_steps=max_steps,
            timeout_s=timeout_s,
            candidates_per_round=candidates_per_round,
            seed_map=seed_map,
        )
        self.save()
        return results

    def get_bests(self, with_dist: bool = False):
        res = {}
        for key, instance in self.instances.items():
            pred, dist = instance.find_best()
            if with_dist:
                res[key] = {"pred": pred, "dist": dist}
            else:
                res[key] = pred
        return res

    def get_sorted_preds(self):
        res = {}
        for key, instance in self.instances.items():
            res[key] = instance.get_topk_codes(len(instance.code_order))
        return res

    def export_records_json(self, out_file: str):
        payload = {}
        for name, instance in self.instances.items():
            preds, asms, dists = instance.export_records()
            payload[name] = {
                "gt_asm": instance.asm,
                "config": instance.best_config.to_str() if instance.best_config is not None else None,
                "preds": preds,
                "asms": asms,
                "dists": dists,
            }

        os.makedirs(os.path.dirname(out_file) or ".", exist_ok=True)
        with open(out_file, "w") as f:
            json.dump(payload, f, indent=2)

        print(f"Saved exported records to {out_file}")

    def load_records_json(self, in_file: str):
        with open(in_file, "r") as f:
            payload = json.load(f)

        loaded_configs = []

        for task_name, info in payload.items():
            if task_name not in self.instances:
                raise ValueError(f"Task {task_name} is not initialized in current decompiler.")

            gt_asm = info.get("gt_asm")
            config_str = info.get("config", None)
            preds = info.get("preds", [])
            asms = info.get("asms", [])
            dists = info.get("dists", [])

            if self.instances[task_name].asm != gt_asm:
                raise ValueError(f"gt_asm mismatch for task {task_name}")

            if not (len(preds) == len(asms) == len(dists)):
                raise ValueError(f"Invalid record length for task {task_name}")

            instance = self.instances[task_name]

            if config_str is not None:
                cfg = Config()
                cfg.from_str(config_str)
                instance.best_config = cfg
                loaded_configs.append(config_str)

            for pred, pred_asm, dist in zip(preds, asms, dists):
                if contains_inline_asm(pred):
                    print(
                        f"[WARN] rejected inline-asm record for "
                        f"{task_name}."
                    )
                    continue
                instance.add_serialized_record(pred=pred, pred_asm=pred_asm, dist=dist)

        if len(loaded_configs) > 0 and all(x == loaded_configs[0] for x in loaded_configs):
            cfg = Config()
            cfg.from_str(loaded_configs[0])
            self.known_config = cfg

        print(f"Loaded records from {in_file}")

    def load_tasks_and_records_json(
        self,
        in_file: str,
        limit: int = 0,
        strip_config: bool = False,
    ):
        """Initialize tasks directly from an exported records JSON.

        This is useful for a later repair stage which does not need to
        redisassemble the benchmark.  Record insertion order is preserved;
        ``limit`` therefore selects the first N exported tasks.
        """
        if limit < 0:
            raise ValueError("limit must be zero or greater")

        with open(in_file, "r") as f:
            payload = json.load(f)

        items = list(payload.items())
        if limit:
            items = items[:limit]
        if not items:
            raise ValueError(f"No tasks found in records file: {in_file}")

        if strip_config:
            for _, info in items:
                info["preds"] = [
                    rm_config(pred) if pred is not None else None
                    for pred in info.get("preds", [])
                ]

        task_names = []
        asms = []
        for task_name, info in items:
            gt_asm = info.get("gt_asm")
            if gt_asm is None:
                raise ValueError(
                    f"Record for task {task_name} has no gt_asm"
                )
            task_names.append(task_name)
            asms.append(gt_asm)

        self.set_tasks(task_names, asms)

        # load_records_json is deliberately strict about initialized tasks,
        # so write only the selected view when a limit was requested.
        if len(items) == len(payload) and not strip_config:
            self.load_records_json(in_file)
        else:
            selected = dict(items)
            selected_path = os.path.join(
                self.save_dir,
                "selected_input_records.json",
            )
            with open(selected_path, "w") as f:
                json.dump(selected, f)
            self.load_records_json(selected_path)

        return task_names

    def dump_best_to_decompile(self, decompile_path: str):
        os.makedirs(decompile_path, exist_ok=True)

        bests = self.get_bests(with_dist=True)
        configs = {}
        for task_name, info in bests.items():
            pred = info["pred"]
            if pred is None:
                continue
            instance_config = self.instances[task_name].best_config
            if instance_config is not None:
                configs[task_name] = instance_config.to_str()
            out_path = os.path.join(decompile_path, f"{task_name}.c")
            with open(out_path, "w") as f:
                f.write(pred)

        with open(
            os.path.join(decompile_path, ".configs.json"),
            "w",
        ) as f:
            json.dump(configs, f, indent=2)

        print(f"Saved best predictions to {decompile_path}")


class DecompilerInstance:
    def __init__(self, task_name, asm):
        self.compiler = Compiler()
        self.asm = asm
        self.task_name = task_name
        self.solved = False

        self.samples = set()
        self.code_score = {}
        self.config_score = {}
        self.code2asm = {}

        self.code_order = []
        self.codes = []
        self.best_config = None

    def gen_info(self):
        info = {
            "task_name": self.task_name,
            "asm": self.asm,
            "solved": self.solved,
            "code_score": self.code_score,
            "config_score": {str(k): v for k, v in self.config_score.items()},
            "best_config": self.best_config.to_str() if self.best_config is not None else None,
        }
        return info

    def export_records(self):
        preds = []
        asms = []
        dists = []

        for code in self.code_order:
            preds.append(code)
            asms.append(self.code2asm.get(code))
            dists.append(1 - self.code_score[code])

        return preds, asms, dists

    def get_topk_codes(self, k: int):
        tups = [(code, score) for code, score in self.code_score.items()]
        tups = sorted(tups, key=lambda x: -x[1])[:k]
        return [x[0] for x in tups]

    def get_topk_pairs(self, k: int):
        codes = self.get_topk_codes(k)
        pairs = []
        for code in codes:
            pred_asm = self.code2asm.get(code)
            if pred_asm is None:
                continue
            pairs.append((code, pred_asm))
        return pairs

    def get_topk_configs(self, k: int):
        tups = [(config, score) for config, score in self.config_score.items()]
        tups = sorted(tups, key=lambda x: -x[1])[:k]
        return [x[0] for x in tups]

    def add_sample(self, sample):
        self.samples.add(sample)

        if sample.dist == 0:
            self.solved = True

        if sample.code not in self.code_score:
            self.code_order.append(sample.code)

        self.codes.append(sample.code)

        score = 1 - sample.dist

        if sample.code not in self.code_score:
            self.code_score[sample.code] = score
            self.code2asm[sample.code] = sample.asm
        else:
            if self.code_score[sample.code] < score:
                self.code2asm[sample.code] = sample.asm
            self.code_score[sample.code] = max(
                self.code_score[sample.code],
                score,
            )

        if sample.config is not None:
            if sample.config not in self.config_score:
                self.config_score[sample.config] = score
            else:
                self.config_score[sample.config] = max(
                    self.config_score[sample.config],
                    score,
                )

    def add_serialized_record(self, pred, pred_asm, dist):
        if pred is None:
            return

        if pred not in self.code_score:
            self.code_order.append(pred)

        self.codes.append(pred)

        score = 1 - dist
        if pred not in self.code_score:
            self.code_score[pred] = score
            self.code2asm[pred] = pred_asm
        else:
            self.code_score[pred] = max(self.code_score[pred], score)
            if self.code2asm.get(pred) is None and pred_asm is not None:
                self.code2asm[pred] = pred_asm

        if dist == 0:
            self.solved = True

    def find_best(self, k: int = None):
        best_pred = None
        best_dist = math.inf

        candidates = self.code_order
        if k is not None:
            candidates = self.get_topk_codes(k)

        for pred in candidates:
            score = self.code_score[pred]
            dist = 1 - score
            if dist < best_dist:
                best_pred = pred
                best_dist = dist

        return best_pred, best_dist
