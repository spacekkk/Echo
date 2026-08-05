import os
import time
import json
import math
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

            try:
                cfg = Config()
                cfg.from_code(code)
                if cfg.compiler is None or cfg.flags is None:
                    configs.append(None)
                else:
                    configs.append(cfg)
            except Exception:
                configs.append(None)
        return configs

    def _get_instance_compile_config(self, instance):
        if self.known_config is not None:
            return self.known_config
        if instance.best_config is not None:
            return instance.best_config
        return None

    def compile_and_record(self, names, codes, configs=None):
        assert len(names) == len(codes)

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

            prompts = [self.model.gen_prompt(simplify_asm(x)) for x in asms]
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

    def apply_neural_repair(
        self,
        topk: int = 5,
        n_repeats: int = 1,
        rounds: int = 1,
        nproc: int = 32,
        topk_map: dict = None,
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

            prompts = [
                self.model.gen_repair_prompt(pred, diff)
                for pred, diff in zip(preds, diffs)
            ]
            codes = self.predict_codes(prompts)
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
                instance.add_serialized_record(pred=pred, pred_asm=pred_asm, dist=dist)

        if len(loaded_configs) > 0 and all(x == loaded_configs[0] for x in loaded_configs):
            cfg = Config()
            cfg.from_str(loaded_configs[0])
            self.known_config = cfg

        print(f"Loaded records from {in_file}")

    def dump_best_to_decompile(self, decompile_path: str):
        os.makedirs(decompile_path, exist_ok=True)

        bests = self.get_bests(with_dist=True)
        for task_name, info in bests.items():
            pred = info["pred"]
            if pred is None:
                continue
            out_path = os.path.join(decompile_path, f"{task_name}.c")
            with open(out_path, "w") as f:
                f.write(pred)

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
