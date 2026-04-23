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


class Decompiler:
    def __init__(
        self,
        server: str = "http://localhost:8000",
        model_name: str = "pdec-1.3b-sft",
        n_gpus: int = 1,
        save_dir: str = ".tmp",
    ):
        self.server = server
        self.model_name = model_name
        self.n_gpus = n_gpus

        self.model = PDecModel(server, model_name, n_gpus)

        self.save_dir = save_dir
        if os.path.exists(save_dir):
            shutil.rmtree(save_dir)
        os.makedirs(save_dir, exist_ok=True)

        self.topk = 5
        self.known_config = None
        self.instances = {}

    def set_tasks(self, task_names: list, asms: list, config: Config = None):
        assert len(task_names) == len(asms)
        assert config is not None

        self.instances = {}
        for name, asm in zip(task_names, asms):
            self.instances[name] = DecompilerInstance(name, asm)

        self.known_config = config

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

    def compile_and_record(self, names, codes):
        assert self.known_config is not None

        configs = [self.known_config for _ in codes]
        samples = compile_codes(
            [
                (self.instances[names[idx]].asm, codes[idx], configs[idx])
                for idx in range(len(names))
            ]
        )

        for name, sample in zip(names, samples):
            if sample is None:
                continue
            self.instances[name].add_sample(sample)

    def predict_codes(self, prompts: list):
        s = time.time()
        responses = self.model.predict(prompts)
        print("Predict code time :", time.time() - s)
        return responses

    def apply_neural_decompile(self, n_repeats: int = 1, rounds: int = 1, nproc: int = 32):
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
            codes = self.predict_codes(prompts)
            self.compile_and_record(names, codes)

            e = time.time()
            print(f"=== neural decompile round: {r}, time {e - s:.4f}")
            print(self.calc_metrics())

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
            s = time.time()

            for name, instance in self.instances.items():
                if instance.solved:
                    continue
                if name not in topk_map:
                    continue

                for pred, pred_asm in topk_map[name]:
                    names += [name] * n_repeats
                    preds += [pred] * n_repeats
                    diffs += [gen_diff(simplify_asm(instance.asm), simplify_asm(pred_asm))] * n_repeats

            if len(names) == 0:
                print(f"[INFO] no repair candidates before repair round {r}.")
                break

            prompts = [
                self.model.gen_repair_prompt(pred, diff)
                for pred, diff in zip(preds, diffs)
            ]
            codes = self.predict_codes(prompts)
            self.compile_and_record(names, codes)

            topk_map = self.build_repair_topk_map(k=topk)

            e = time.time()
            print(f"=== neural repair round: {r}, time {e - s:.4f}")
            print(self.calc_metrics())

        self.save()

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

        for task_name, info in payload.items():
            if task_name not in self.instances:
                raise ValueError(f"Task {task_name} is not initialized in current decompiler.")

            gt_asm = info.get("gt_asm")
            preds = info.get("preds", [])
            asms = info.get("asms", [])
            dists = info.get("dists", [])

            if self.instances[task_name].asm != gt_asm:
                raise ValueError(f"gt_asm mismatch for task {task_name}")

            if not (len(preds) == len(asms) == len(dists)):
                raise ValueError(f"Invalid record length for task {task_name}")

            instance = self.instances[task_name]
            for pred, pred_asm, dist in zip(preds, asms, dists):
                instance.add_serialized_record(pred=pred, pred_asm=pred_asm, dist=dist)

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

    def gen_info(self):
        info = {
            "task_name": self.task_name,
            "asm": self.asm,
            "solved": self.solved,
            "code_score": self.code_score,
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

        if sample.code not in self.code_score:
            self.code_score[sample.code] = 1 - sample.dist
            self.code2asm[sample.code] = sample.asm
        else:
            if self.code_score[sample.code] < 1 - sample.dist:
                self.code2asm[sample.code] = sample.asm
            self.code_score[sample.code] = max(
                self.code_score[sample.code],
                1 - sample.dist,
            )

        if sample.config not in self.config_score:
            self.config_score[sample.config] = 1 - sample.dist
        else:
            self.config_score[sample.config] = max(
                self.config_score[sample.config],
                1 - sample.dist,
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