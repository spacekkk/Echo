#!/usr/bin/env python3
"""Run the fast semantic-rewrite repair directly on an exported record JSON."""

import argparse
import json

from pdec.configs import Config
from pdec.synth.repair import SynthRepairer


class RecordInstance:
    """Minimal DecompilerInstance-compatible view over one JSON record."""

    def __init__(self, info):
        self.info = info
        self.asm = info["gt_asm"]
        self.solved = any(dist == 0 for dist in info["dists"])
        self.code_order = list(info["preds"])
        self.best_config = Config()
        self.best_config.from_str(info["config"])

    def get_topk_codes(self, k):
        ranked = sorted(
            zip(self.info["dists"], self.info["preds"]),
            key=lambda item: item[0],
        )
        return [code for _, code in ranked[:k]]

    def find_best(self):
        index = min(
            range(len(self.info["dists"])),
            key=self.info["dists"].__getitem__,
        )
        return self.info["preds"][index], self.info["dists"][index]

    def add_serialized_record(self, pred, pred_asm, dist):
        self.info["preds"].append(pred)
        self.info["asms"].append(pred_asm)
        self.info["dists"].append(dist)
        if dist == 0:
            self.solved = True


def parse_args():
    parser = argparse.ArgumentParser(
        description="Repair record JSON using only semantic control-flow rewrites.",
    )
    parser.add_argument("input_json")
    parser.add_argument("output_json")
    parser.add_argument("--topk", type=int, default=3)
    parser.add_argument("--jobs", type=int, default=None)
    parser.add_argument("--max-steps", type=int, default=128)
    parser.add_argument("--timeout", type=float, default=60)
    parser.add_argument("--candidates-per-round", type=int, default=32)
    parser.add_argument(
        "--limit",
        type=int,
        default=0,
        help="Only process the first N records (0 means all).",
    )
    return parser.parse_args()


def main():
    args = parse_args()
    with open(args.input_json, encoding="utf-8") as stream:
        payload = json.load(stream)

    selected = list(payload.items())
    if args.limit:
        selected = selected[:args.limit]
    instances = {
        name: RecordInstance(info)
        for name, info in selected
        if info.get("preds") and info.get("dists") and info.get("config")
    }

    before = {
        name: instance.find_best()[1]
        for name, instance in instances.items()
    }
    SynthRepairer(instances).apply(
        topk=args.topk,
        num_workers=args.jobs,
        max_steps=args.max_steps,
        timeout_s=args.timeout,
        candidates_per_round=args.candidates_per_round,
    )
    after = {
        name: instance.find_best()[1]
        for name, instance in instances.items()
    }

    improved = sum(after[name] < before[name] for name in instances)
    print(
        f"[SUMMARY] improved {improved}/{len(instances)}; "
        f"mean dist {sum(before.values()) / len(before):.6f} -> "
        f"{sum(after.values()) / len(after):.6f}"
        if instances
        else "[SUMMARY] no eligible records"
    )
    with open(args.output_json, "w", encoding="utf-8") as stream:
        json.dump(payload, stream, indent=2)
    print(f"Saved {args.output_json}")


if __name__ == "__main__":
    main()
