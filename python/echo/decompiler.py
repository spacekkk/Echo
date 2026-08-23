import os
import time
import json
import math
import re
import shutil
import subprocess
import tempfile
import warnings
from concurrent.futures import ThreadPoolExecutor, as_completed

from tqdm import tqdm

warnings.simplefilter(action="ignore", category=FutureWarning)
warnings.filterwarnings("ignore", category=FutureWarning, module="torch.cuda")

os.environ["TOKENIZERS_PARALLELISM"] = "false"

from echo.compiler import *
from echo.utils import *
from echo.configs import *
from echo.model import EchoModel
from echo.synth.repair import SynthRepairer
from echo.synth.synth_configs import ConfigSynthesizer


_psychec_warning_emitted = False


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


def extract_function_definitions(code: str) -> str:
    """Extract top-level C function definitions from a noisy prediction."""
    if not code:
        return ""

    # Keep indexes aligned with the original text while hiding constructs
    # whose braces and semicolons do not belong to the C grammar.
    scrubbed = re.sub(
        r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
        lambda match: re.sub(r"[^\n]", " ", match.group(0)),
        code,
        flags=re.DOTALL,
    )
    scrubbed = re.sub(
        r"(?m)^[ \t]*#(?:\\\n|[^\n])*(?:\n|$)",
        lambda match: re.sub(r"[^\n]", " ", match.group(0)),
        scrubbed,
    )

    definitions = []
    depth = 0
    item_start = 0
    function_start = None
    for index, char in enumerate(scrubbed):
        if char == "{" and depth == 0:
            header = scrubbed[item_start:index].strip()
            looks_like_function = (
                "(" in header
                and ")" in header
                and re.search(r"\)\s*(?:__attribute__\s*\(.*\)\s*)?$", header)
            )
            function_start = item_start if looks_like_function else None
            depth = 1
        elif char == "{" and depth > 0:
            depth += 1
        elif char == "}" and depth > 0:
            depth -= 1
            if depth == 0:
                if function_start is not None:
                    definition = code[function_start:index + 1].strip()
                    if definition:
                        definitions.append(definition)
                function_start = None
                item_start = index + 1
        elif char == ";" and depth == 0:
            item_start = index + 1

    return "\n\n".join(definitions)


def _find_psychec_binary(name: str):
    found = shutil.which(name)
    if found:
        return found

    repo_root = os.path.abspath(os.path.join(os.path.dirname(__file__), "../.."))
    psychec_root = os.environ.get(
        "ECHO_PSYCHEC_ROOT",
        os.path.join(repo_root, "thirdparty", "psychec"),
    )
    candidate = os.path.join(psychec_root, name)
    return (
        candidate
        if os.path.isfile(candidate) and os.access(candidate, os.X_OK)
        else None
    )


def warn_if_psychec_unavailable():
    """Warn once and return whether both required PsycheC tools are usable."""
    global _psychec_warning_emitted

    missing = [
        name
        for name in ("psychecgen", "psychecsolver-exe")
        if _find_psychec_binary(name) is None
    ]
    if missing and not _psychec_warning_emitted:
        print(
            "[WARN] PsycheC is unavailable (missing or not executable: "
            f"{', '.join(missing)}); continuing without dependency synthesis."
        )
        _psychec_warning_emitted = True
    return not missing


def rewrite_with_psychec(code: str, timeout: int = 10):
    """Infer dependencies for the function-only portion of *code*."""
    functions = extract_function_definitions(code)
    if not functions:
        return None

    generator = _find_psychec_binary("psychecgen")
    solver = _find_psychec_binary("psychecsolver-exe")
    if generator is None or solver is None:
        return None

    try:
        with tempfile.TemporaryDirectory() as workdir:
            source_path = os.path.join(workdir, "prediction.c")
            constraints_path = os.path.join(workdir, "prediction.cstr")
            dependencies_path = os.path.join(workdir, "prediction.h")
            with open(source_path, "w", encoding="utf-8") as source_file:
                source_file.write(functions + "\n")

            subprocess.run(
                [generator, source_path, "-o", constraints_path],
                check=True,
                capture_output=True,
                text=True,
                timeout=timeout,
            )
            subprocess.run(
                [solver, "-i", constraints_path, "-o", dependencies_path],
                check=True,
                capture_output=True,
                text=True,
                timeout=timeout,
            )
            with open(dependencies_path, encoding="utf-8") as dep_file:
                dependencies = dep_file.read().strip()
    except (OSError, subprocess.SubprocessError):
        return None

    return (dependencies + "\n" if dependencies else "") + functions


def rewrite_codes_with_psychec(
    codes,
    max_workers=None,
    timeout: int = 10,
):
    """Run independent PsycheC dependency synthesis jobs concurrently."""
    if not codes:
        return []

    if not warn_if_psychec_unavailable():
        return [None] * len(codes)

    if max_workers is None:
        try:
            max_workers = int(os.environ.get("ECHO_PSYCHEC_WORKERS", "16"))
        except ValueError:
            max_workers = 16
    max_workers = max(1, min(max_workers, len(codes)))
    results = [None] * len(codes)

    print(f"[psychec] jobs={len(codes)} | workers={max_workers}")
    with ThreadPoolExecutor(max_workers=max_workers) as executor:
        futures = {
            executor.submit(rewrite_with_psychec, code, timeout): index
            for index, code in enumerate(codes)
        }
        for future in tqdm(
            as_completed(futures),
            total=len(futures),
            desc="PsycheC rewrite",
        ):
            index = futures[future]
            try:
                results[index] = future.result()
            except Exception:
                # Match rewrite_with_psychec's fallback contract: one broken
                # external job must not abort the whole decompilation batch.
                results[index] = None

    return results


class Decompiler:
    def __init__(
        self,
        server: str = "http://localhost:8000",
        model_name: str = "echo-1.3b-sft",
        n_gpus: int = 1,
        model=None,
        extended_configs: list = None,
    ):
        self.server = server
        self.model_name = model_name
        self.n_gpus = n_gpus

        if model is not None:
            self.model = model
        elif server != None:
            self.model = EchoModel(server, model_name, n_gpus)
        else:
            self.model = None


        self.topk = 5
        self.known_config = None
        self.instances = {}
        self.extended_configs = list(extended_configs or [])
        self.match_rate_history = []
        self.edit_dist_history = []

    def set_extended_configs(self, configs=None):
        """Set extra compiler configurations considered during synthesis."""
        self.extended_configs = list(configs or [])

    def set_tasks(self, task_names: list, asms: list, config: Config = None):
        assert len(task_names) == len(asms)

        self.instances = {}
        self.match_rate_history = []
        self.edit_dist_history = []
        for name, asm in zip(task_names, asms):
            self.instances[name] = DecompilerInstance(name, asm)

        self.known_config = config

        if self.known_config is not None:
            for instance in self.instances.values():
                instance.best_config = self.known_config

        config_label = self.known_config or "infer per task"
        print(f"[tasks] count={len(self.instances)} | config={config_label}")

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

    def record_round_metrics(self):
        """Append the current best metrics for one completed pipeline round."""
        match_rate, edit_dist = self.calc_metrics()
        self.match_rate_history.append(match_rate)
        self.edit_dist_history.append(edit_dist)
        return match_rate, edit_dist

    def print_stage_summary(self, label: str, improved=None):
        match_rate, avg_dist = self.calc_metrics()
        fields = [
            f">>> MATCH RATE={match_rate:.2%}",
            f"AVG DIST={avg_dist:.4f} <<<",
        ]
        if improved is not None:
            improved_count = (
                improved
                if isinstance(improved, int)
                else len(set(improved))
            )
            fields.append(f"improved={improved_count}")
        print(f"[result] {label} | " + " | ".join(fields))

    @staticmethod
    def print_phase(number: int, title: str):
        print("\n" + "-" * 72)
        print(f"Phase {number} | {title}")
        print("-" * 72)

    @staticmethod
    def print_round(kind: str, current: int, total: int):
        print(f"\n{kind} round {current}/{total}")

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

    def compile_and_record(
        self,
        names,
        codes,
        configs=None,
        psychec_fallback=True,
    ):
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
            code = rm_config(codes[idx])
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

        # Non-LLM predictions often contain inconsistent declarations around
        # an otherwise useful function.  On compilation failure, discard that
        # surrounding text, let PsycheC synthesize the required declarations,
        # and compile the rewritten source.  A successful retry replaces the
        # original sample so records contain the source that was truly built.
        retry_inputs = []
        retry_indexes = []
        if psychec_fallback:
            failed = []
            for index, (sample, compile_input) in enumerate(
                zip(samples, compile_inputs)
            ):
                if sample is not None and sample.asm is not None:
                    continue
                target_asm, code, config = compile_input
                failed.append((index, target_asm, code, config))
            rewrites = rewrite_codes_with_psychec(
                [code for _, _, code, _ in failed]
            )
            for (index, target_asm, code, config), rewritten in zip(
                failed,
                rewrites,
            ):
                if rewritten is None or rewritten == code:
                    continue
                retry_indexes.append(index)
                retry_inputs.append((target_asm, rewritten, config))

        if retry_inputs:
            print(f"[psychec] retrying={len(retry_inputs)}")
            retry_samples = compile_codes(retry_inputs)
            retry_passed = 0
            for index, retry_sample in zip(retry_indexes, retry_samples):
                if retry_sample is not None and retry_sample.asm is not None:
                    samples[index] = retry_sample
                    retry_passed += 1
            print(
                f"[psychec] compiled={retry_passed}/{len(retry_inputs)} "
                f"({retry_passed / len(retry_inputs):.1%})"
            )

        for name, sample in zip(valid_names, samples):
            if sample is None:
                continue
            self.instances[name].add_sample(sample)

    def predict_codes(self, prompts: list, temperature = 0.8):
        return self.model.predict(prompts, temperature=temperature)

    def _recompile_instances_with_best_configs(self, best_configs: dict):
        names = []
        codes = []
        configs = []

        for name, instance in self.instances.items():
            best_config = best_configs.get(name, None)
            for code in instance.get_topk_codes(50):
                names.append(name)
                codes.append(code)
                configs.append(best_config)

        # These exact code/config pairs were already compiled while scoring
        # the final task-local config pools.  Do not run the sequential
        # PsycheC fallback here: it is both redundant and would write back a
        # different source program from the one used to select the config.
        self.compile_and_record(
            names,
            codes,
            configs,
            psychec_fallback=False,
        )

        for name, instance in self.instances.items():
            best_config = best_configs.get(name, None)
            # Config synthesis can legitimately have no result for a task
            # which Phase 1 already solved.  Keep the config attached to that
            # exact-match sample instead of making the match irreproducible.
            if best_config is not None:
                instance.best_config = best_config

    def run_config_synthesis(
        self,
        topk: int = 5,
        rounds: int = 3,
        keep: int = 8,
        extended_configs: list = None,
    ):
        print("\n[config] starting configuration synthesis")
        before_match, before_dist = self.calc_metrics()
        print(
            f"[metrics:before] >>> MATCH RATE={before_match:.2%} | "
            f"AVG DIST={before_dist:.4f} <<<"
        )
        synthesizer = ConfigSynthesizer(
            self.instances,
            known_config=self.known_config,
            extended_configs=(
                self.extended_configs
                if extended_configs is None else extended_configs
            ),
        )
        best_configs = synthesizer.synthesize(
            topk=topk,
            rounds=rounds,
            keep=keep,
        )

        if best_configs is None:
            print("[config] no valid synthesis candidates")
            print(
                f"[metrics:after]  >>> MATCH RATE={before_match:.2%} | "
                f"AVG DIST={before_dist:.4f} <<<"
            )
            return

        self._recompile_instances_with_best_configs(best_configs)

        solved = sum(config is not None for config in best_configs.values())
        after_match, after_dist = self.calc_metrics()
        print(
            f"[metrics:after]  >>> MATCH RATE={after_match:.2%} | "
            f"AVG DIST={after_dist:.4f} <<< | "
            f"selected={solved}/{len(self.instances)}"
        )
        self.record_round_metrics()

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
        temperature: float = 0.8,
        num_workers: int = None,
        rule_max_steps: int = 128,
        rule_timeout_s: int = 300,
        rule_candidates_per_round: int = 32,
        synth_topk: int = 5,
        synth_rounds: int = 3,
        synth_keep: int = 8,
        seed: int = 1234,
        start_phase: int = 1,
        resume_json: str = None,
        resume_limit: int = 0,
        phase_json_paths: dict = None,
    ):
        """Run the three-stage decompilation/refinement workflow.

        Stage 1 performs initial decompilation and finalizes compiler configs.
        Stage 2 repeats rule then neural refinement.
        Stage 3 repeats LLM refinement.
        
        If Stage 1 itself uses an LLM, later rounds use LLM refinement only,
         as there is no separate neural model.

        Set ``start_phase`` to 2 or 3 together with ``resume_json`` to resume
        from a JSON exported after the preceding phase.  ``phase_json_paths``
        maps phase numbers to output paths and exports a checkpoint after each
        phase that actually runs.
        """
        if start_phase not in (1, 2, 3):
            raise ValueError("start_phase must be 1, 2, or 3")
        if start_phase == 1 and resume_json is not None:
            raise ValueError("resume_json requires start_phase 2 or 3")
        if start_phase > 1 and resume_json is None:
            raise ValueError("resume_json is required when start_phase > 1")
        if resume_limit < 0:
            raise ValueError("resume_limit must be zero or greater")
        phase_json_paths = phase_json_paths or {}

        if not initial_is_llm and (
            (start_phase == 1 and initial_rounds > 0)
            or (start_phase <= 2 and rule_neural_rounds > 0)
        ):
            warn_if_psychec_unavailable()

        for value, label in [
            (initial_rounds, "initial_rounds"),
            (rule_neural_rounds, "rule_neural_rounds"),
            (llm_rounds, "llm_rounds"),
        ]:
            if value < 0:
                raise ValueError(f"{label} must be zero or greater")
        if start_phase == 1 and initial_rounds == 0:
            raise ValueError("initial_rounds must be at least one")

        initial_model = initial_model or self.model
        neural_model = neural_model or self.model
        if start_phase == 1 and initial_model is None:
            raise ValueError("initial_model is required")
        if llm_rounds and llm_model is None:
            raise ValueError("llm_model is required when llm_rounds > 0")

        if start_phase > 1:
            if self.instances:
                self.load_records_json(resume_json)
            else:
                self.load_tasks_and_records_json(
                    resume_json,
                    limit=resume_limit,
                )
            self.print_stage_summary(f"Resumed before Phase {start_phase}")
        else:
            self.print_phase(1, "Initial decompilation")
            self._run_with_model(
                initial_model,
                self.apply_neural_decompile,
                n_repeats=initial_repeats,
                rounds=initial_rounds,
                synth_topk=synth_topk,
                synth_rounds=synth_rounds,
                synth_keep=synth_keep,
                temperature=temperature,
                psychec_fallback=not initial_is_llm,
            )
            self.print_stage_summary("Phase 1 complete")
            if 1 in phase_json_paths:
                self.export_records_json(phase_json_paths[1])

        if initial_is_llm:
            if rule_neural_rounds:
                print(
                    "[skip] Phase 2 | initial model is already an LLM"
                )
            if llm_rounds:
                self.print_phase(3, "LLM refinement")
            for round_index in range(llm_rounds):
                self.print_round("LLM", round_index + 1, llm_rounds)
                current_best_map = self.build_seed_map(k=1)
                improved = self._run_with_model(
                    llm_model,
                    self.apply_seed_repair,
                    seed_map=current_best_map,
                    n_repeats=llm_repair_repeats,
                    include_target_asm=True,
                    fix_compile_errors=True,
                    temperature=temperature,
                )
                self.print_stage_summary("LLM", improved)
                self.record_round_metrics()
            if 3 in phase_json_paths:
                self.export_records_json(phase_json_paths[3])
            return

        if start_phase <= 2:
            if rule_neural_rounds:
                self.print_phase(2, "Rule + neural refinement")
            for round_index in range(rule_neural_rounds):
                self.print_round("Rule/neural", round_index + 1, rule_neural_rounds)
                # Start every round from the current global top-k.  Results
                # produced by earlier rounds can therefore replace weaker
                # Phase-1 candidates instead of refining a frozen seed set.
                seed_map = self.build_seed_map(k=topk)
                print(
                    f"[seeds] count={sum(len(seeds) for seeds in seed_map.values())} "
                    f"| tasks={len(seed_map)}"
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
                self.print_stage_summary("Rule", improved)
                improved = self._run_with_model(
                    neural_model,
                    self.apply_seed_repair,
                    seed_map=seed_map,
                    n_repeats=neural_repair_repeats,
                    include_target_asm=False,
                    temperature=temperature,
                    psychec_fallback=True,
                )
                self.print_stage_summary("Neural", improved)
                self.record_round_metrics()
            if 2 in phase_json_paths:
                self.export_records_json(phase_json_paths[2])

        # Rebuild from the records at the Phase-2 boundary.  This makes a
        # resumed Phase 3 equivalent to an uninterrupted pipeline run.
        seed_map = self.build_seed_map(k=topk)

        if llm_rounds:
            self.print_phase(3, "LLM refinement")
        for round_index in range(llm_rounds):
            self.print_round("LLM", round_index + 1, llm_rounds)
            improved = self._run_with_model(
                llm_model,
                self.apply_seed_repair,
                seed_map=self.build_seed_map(k=1),
                n_repeats=llm_repair_repeats,
                include_target_asm=True,
                fix_compile_errors=True,
                temperature=temperature,
            )
            self.print_stage_summary("LLM", improved)
            self.record_round_metrics()
        if 3 in phase_json_paths:
            self.export_records_json(phase_json_paths[3])

    def apply_neural_decompile(
        self,
        n_repeats: int = 1,
        rounds: int = 1,
        nproc: int = 32,
        synth_topk: int = 5,
        synth_rounds: int = 3,
        synth_keep: int = 8,
        temperature: float = 0.8,
        psychec_fallback: bool = True,
    ):
        for r in range(rounds):
            if r:
                print()
            names = []
            asms = []
            s = time.time()

            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                names += [name] * n_repeats
                asms += [instance.asm] * n_repeats

            if len(names) == 0:
                print(f"[skip] neural round {r + 1}/{rounds} | all tasks solved")
                self.record_round_metrics()
                continue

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
            print(f"[neural] round={r + 1}/{rounds} | prompts={len(prompts)}")
            codes = self.predict_codes(prompts, temperature = temperature)

            if self.known_config is not None:
                self.compile_and_record(
                    names,
                    codes,
                    [self.known_config] * len(codes),
                    psychec_fallback=psychec_fallback,
                )
            else:
                configs = self._infer_configs_from_codes(codes)
                self.compile_and_record(
                    names,
                    codes,
                    configs,
                    psychec_fallback=psychec_fallback,
                )

            e = time.time()
            match_rate, avg_dist = self.calc_metrics()
            print(
                f"[neural] completed | time={e - s:.2f}s | "
                f">>> MATCH RATE={match_rate:.2%} | "
                f"AVG DIST={avg_dist:.4f} <<<"
            )
            self.record_round_metrics()

        if self.known_config is not None:
            for instance in self.instances.values():
                instance.best_config = self.known_config
        else:
            self.run_config_synthesis(
                topk=synth_topk,
                rounds=synth_rounds,
                keep=synth_keep,
            )

    
    def apply_external(self, names_, prompts_, config, n_repeats, rounds, temperature):
        assert len(prompts_) == n_repeats * len(self.instances)
        for r in range(rounds):
            if r:
                print()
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
                print(f"[skip] external round {r + 1}/{rounds} | all tasks solved")
                self.record_round_metrics()
                continue

            print(f"[external] round={r + 1}/{rounds} | prompts={len(prompts)}")
            codes = self.predict_codes(prompts, temperature = temperature)

            self.compile_and_record(names, codes, [config] * len(codes))

            e = time.time()
            match_rate, avg_dist = self.calc_metrics()
            print(
                f"[external] completed | time={e - s:.2f}s | "
                f">>> MATCH RATE={match_rate:.2%} | "
                f"AVG DIST={avg_dist:.4f} <<<"
            )
            self.record_round_metrics()

        for instance in self.instances.values():
            instance.best_config = config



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
        """Snapshot the current top-k as independent refinement trajectories."""
        seed_map = {}
        missing_config_count = 0
        for name, instance in self.instances.items():
            if instance.solved:
                continue
            seeds = []
            for code in instance.get_topk_codes(k):
                pred_asm = instance.code2asm.get(code)
                compile_error = None
                if pred_asm is None:
                    config = self._get_instance_compile_config(instance)
                    if config is None:
                        missing_config_count += 1
                        compile_error = (
                            "No compiler config was selected for this task."
                        )
                    else:
                        try:
                            instance.compiler.apply(
                                code,
                                config,
                                raise_on_error=True,
                            )
                        except CompilationError as exc:
                            compile_error = "\n".join(
                                part for part in [
                                    f"{exc.stage}: {exc}", exc.stderr,
                                    exc.stdout,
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
        if missing_config_count:
            print(
                f"[WARN] retained {missing_config_count} seeds without a "
                "selected compiler config; refinement will skip them."
            )
        return seed_map

    def apply_seed_repair(
        self,
        seed_map,
        n_repeats=1,
        include_target_asm=False,
        fix_compile_errors=False,
        temperature=0.8,
        psychec_fallback=False,
        config_candidates=3,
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
                            config=cfg.to_str(),
                        ))
                    else:
                        prompts.append(self.model.gen_repair_prompt(
                            current["code"], diff, config=cfg.to_str(),
                        ))

        if not prompts:
            print("[repair] skipped | no unsolved seeds")
            return []

        print(
            f"[repair] prompts={len(prompts)} | "
            f"seeds={sum(len(seeds) for seeds in seed_map.values())}"
        )
        codes = self.predict_codes(prompts, temperature=temperature)
        codes = [rm_config(code) if code is not None else None for code in codes]
        codes = filter_inline_asm_predictions(names, codes)
        compile_inputs = []
        metadata = []
        for name, seed_index, code, cfg in zip(
            names, seed_indexes, codes, configs
        ):
            if code is None:
                continue
            instance = self.instances[name]
            candidate_configs = [cfg]
            if self.known_config is None:
                candidate_configs.extend(
                    instance.get_topk_configs(config_candidates)
                )
            unique_configs = []
            for candidate_cfg in candidate_configs:
                if candidate_cfg not in unique_configs:
                    unique_configs.append(candidate_cfg)
            for candidate_cfg in unique_configs[:config_candidates]:
                compile_inputs.append((instance.asm, code, candidate_cfg))
                metadata.append((name, seed_index, code))

        samples = compile_codes(compile_inputs) if compile_inputs else []
        retry_inputs = []
        retry_indexes = []
        if psychec_fallback:
            failed = []
            for index, (sample, compile_input) in enumerate(
                zip(samples, compile_inputs)
            ):
                if sample is not None and sample.asm is not None:
                    continue
                target_asm, code, cfg = compile_input
                failed.append((index, target_asm, code, cfg))
            rewrites = rewrite_codes_with_psychec(
                [code for _, _, code, _ in failed]
            )
            for (index, target_asm, code, cfg), rewritten in zip(
                failed,
                rewrites,
            ):
                if rewritten is None or rewritten == code:
                    continue
                retry_indexes.append(index)
                retry_inputs.append((target_asm, rewritten, cfg))

        if retry_inputs:
            print(f"[psychec] retrying={len(retry_inputs)}")
            retry_samples = compile_codes(retry_inputs)
            retry_passed = 0
            for index, retry_sample in zip(retry_indexes, retry_samples):
                if retry_sample is None or retry_sample.asm is None:
                    continue
                samples[index] = retry_sample
                name, seed_index, _ = metadata[index]
                metadata[index] = (name, seed_index, retry_sample.code)
                retry_passed += 1
            print(
                f"[psychec] compiled={retry_passed}/{len(retry_inputs)} "
                f"({retry_passed / len(retry_inputs):.1%})"
            )

        improved_names = set()
        for (name, seed_index, code), sample in zip(metadata, samples):
            if sample is None:
                continue
            self.instances[name].add_sample(sample)
            current = seed_map[name][seed_index]
            materially_improved = score_improved(
                current["dist"], sample.dist
            )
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
                if materially_improved:
                    improved_names.add(name)
        improved_names = sorted(improved_names)
        return improved_names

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
            if r:
                print()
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
                print(f"[skip] repair round {r + 1}/{rounds} | no candidates")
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
                        config=cfg.to_str(),
                    )
                    for name, pred, diff, cfg in zip(
                        names,
                        prompt_preds,
                        diffs,
                        configs,
                    )
                ]
            else:
                prompts = [
                    self.model.gen_repair_prompt(
                        pred, diff, config=cfg.to_str()
                    )
                    for pred, diff, cfg in zip(prompt_preds, diffs, configs)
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
            match_rate, avg_dist = self.calc_metrics()
            print(
                f"[repair] round={r + 1}/{rounds} | time={e - s:.2f}s | "
                f">>> MATCH RATE={match_rate:.2%} | "
                f"AVG DIST={avg_dist:.4f} <<<"
            )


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
        return repairer.apply(
            topk=topk,
            num_workers=num_workers,
            max_steps=max_steps,
            timeout_s=timeout_s,
            candidates_per_round=candidates_per_round,
            seed_map=seed_map,
        )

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
        payload = {
            "__metrics__": {
                "match_rate": self.match_rate_history,
                "edit_dist": self.edit_dist_history,
            },
        }
        for name, instance in self.instances.items():
            preds, asms, dists = instance.export_records()
            best_config = instance.get_best_config()
            payload[name] = {
                "gt_asm": instance.asm,
                "config": (
                    best_config.to_str()
                    if best_config is not None else None
                ),
                "preds": preds,
                "asms": asms,
                "dists": dists,
                "configs": instance.export_record_configs(),
            }

        os.makedirs(os.path.dirname(out_file) or ".", exist_ok=True)
        with open(out_file, "w") as f:
            json.dump(payload, f, indent=2)

        print(f"[checkpoint] saved={out_file}")

    def _load_records_payload(self, payload):
        metrics = payload.get("__metrics__", {})
        match_rates = metrics.get("match_rate", [])
        edit_dists = metrics.get("edit_dist", [])
        if len(match_rates) != len(edit_dists):
            raise ValueError(
                "Invalid metric history: match_rate and edit_dist lengths differ"
            )
        self.match_rate_history = list(match_rates)
        self.edit_dist_history = list(edit_dists)

        loaded_configs = []

        for task_name, info in payload.items():
            if task_name == "__metrics__":
                continue
            if task_name not in self.instances:
                raise ValueError(f"Task {task_name} is not initialized in current decompiler.")

            gt_asm = info.get("gt_asm")
            config_str = info.get("config", None)
            preds = info.get("preds", [])
            asms = info.get("asms", [])
            dists = info.get("dists", [])
            record_configs = info.get("configs")

            if self.instances[task_name].asm != gt_asm:
                raise ValueError(f"gt_asm mismatch for task {task_name}")

            if not (len(preds) == len(asms) == len(dists)):
                raise ValueError(f"Invalid record length for task {task_name}")
            if (
                record_configs is not None
                and len(record_configs) != len(preds)
            ):
                raise ValueError(
                    f"Invalid record config length for task {task_name}"
                )

            instance = self.instances[task_name]

            if config_str is not None:
                cfg = Config()
                cfg.from_str(config_str)
                instance.best_config = cfg
                loaded_configs.append(config_str)

            if record_configs is None:
                # Backward compatibility: old checkpoints only stored one
                # task-level config.
                record_configs = [config_str] * len(preds)

            for pred, pred_asm, dist, record_config_str in zip(
                preds, asms, dists, record_configs
            ):
                if contains_inline_asm(pred):
                    print(
                        f"[WARN] rejected inline-asm record for "
                        f"{task_name}."
                    )
                    continue
                record_config = None
                if record_config_str is not None:
                    record_config = Config()
                    record_config.from_str(record_config_str)
                instance.add_serialized_record(
                    pred=pred,
                    pred_asm=pred_asm,
                    dist=dist,
                    config=record_config,
                )

        if len(loaded_configs) > 0 and all(x == loaded_configs[0] for x in loaded_configs):
            cfg = Config()
            cfg.from_str(loaded_configs[0])
            self.known_config = cfg

    def load_records_json(self, in_file: str):
        with open(in_file, "r") as f:
            payload = json.load(f)

        self._load_records_payload(payload)

        print(f"[checkpoint] loaded={in_file}")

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

        items = [
            item for item in payload.items()
            if item[0] != "__metrics__"
        ]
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

        record_count = len(payload) - ("__metrics__" in payload)
        if len(items) == record_count and not strip_config:
            self.load_records_json(in_file)
        else:
            selected_payload = dict(items)
            if "__metrics__" in payload:
                selected_payload["__metrics__"] = payload["__metrics__"]
            self._load_records_payload(selected_payload)
            print(f"[checkpoint] loaded={in_file} | tasks={len(items)}")

        return task_names

    def dump_best_to_decompile(self, decompile_path: str):
        os.makedirs(decompile_path, exist_ok=True)

        bests = self.get_bests(with_dist=True)
        configs = {}
        for task_name, info in bests.items():
            pred = info["pred"]
            if pred is None:
                continue
            instance_config = self.instances[task_name].get_best_config()
            if instance_config is not None:
                configs[task_name] = instance_config.to_str()
            out_path = os.path.join(decompile_path, f"{task_name}.c")
            with open(out_path, "w") as f:
                if instance_config is not None:
                    f.write(instance_config.to_str())
                    f.write("\n// <|end_of_config|>\n")
                f.write(pred)

        with open(
            os.path.join(decompile_path, ".configs.json"),
            "w",
        ) as f:
            json.dump(configs, f, indent=2)

        print(f"[output] predictions={decompile_path}")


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
        self.code2config = {}

        self.code_order = []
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

    def export_record_configs(self):
        return [
            self.code2config[code].to_str()
            if self.code2config.get(code) is not None else None
            for code in self.code_order
        ]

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

        score = 1 - sample.dist

        old_score = self.code_score.get(sample.code)
        if old_score is None:
            self.code_score[sample.code] = score
            self.code2asm[sample.code] = sample.asm
            self.code2config[sample.code] = sample.config
        else:
            if old_score < score:
                self.code2asm[sample.code] = sample.asm
                self.code2config[sample.code] = sample.config
            elif old_score == score and self.code2config.get(sample.code) is None:
                self.code2config[sample.code] = sample.config
            self.code_score[sample.code] = max(
                self.code_score[sample.code],
                score,
            )

        if sample.dist == 0 and sample.config is not None:
            # Phase-1 exact matches must carry the compiler configuration
            # which produced the matching assembly.
            self.best_config = sample.config

        if sample.config is not None:
            if sample.config not in self.config_score:
                self.config_score[sample.config] = score
            else:
                self.config_score[sample.config] = max(
                    self.config_score[sample.config],
                    score,
                )

    def add_serialized_record(self, pred, pred_asm, dist, config=None):
        if pred is None:
            return

        if pred not in self.code_score:
            self.code_order.append(pred)

        score = 1 - dist
        if pred not in self.code_score:
            self.code_score[pred] = score
            self.code2asm[pred] = pred_asm
            self.code2config[pred] = config
        else:
            old_score = self.code_score[pred]
            self.code_score[pred] = max(self.code_score[pred], score)
            if old_score < score or (
                self.code2asm.get(pred) is None and pred_asm is not None
            ):
                self.code2asm[pred] = pred_asm
                self.code2config[pred] = config
            elif self.code2config.get(pred) is None and config is not None:
                self.code2config[pred] = config

        if dist == 0:
            self.solved = True
            if config is not None:
                self.best_config = config

    def get_best_config(self):
        pred, _ = self.find_best()
        if pred is not None and self.code2config.get(pred) is not None:
            return self.code2config[pred]
        return self.best_config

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
