"""Convert compiled repair JSON files to verl's parquet format."""

import argparse
import glob
import json
import os
import random
from pathlib import Path

import pandas as pd
from tqdm import tqdm

from pdec.configs import rm_config
from pdec.utils import edit_dist, gen_diff, simplify_asm


SYSTEM_PROMPT = """You are an expert C decompiler and compiler-repair assistant.
Repair the candidate C code so that compiling it with the specified configuration
produces assembly as close as possible to the target assembly.

Strict output requirements:
1. Include a brief reasoning of the assembly and the predicted code.
2. Then return the complete compilable C program inside <Ccode>...</Ccode>.
3. <Ccode> must be the final section. Do not put Markdown fences, prose, or any
   text after </Ccode>. Preserve required declarations and dependencies.
"""


def gen_rl_data(record, source: str, split: str):
    if not isinstance(record, (list, tuple)) or len(record) < 6:
        raise ValueError("expected [code, pred, asm, pred_asm, config, dist]")
    _code, pred, asm, pred_asm, config, _dist = record[:6]
    candidate = rm_config(pred)
    truth_asm = simplify_asm(asm)
    candidate_asm = simplify_asm(pred_asm)
    diff = gen_diff(truth_asm, candidate_asm)
    distance = edit_dist(truth_asm, candidate_asm)
    assert distance > 0 
    user_prompt = (
        f"/no_think\nCompiler configuration:\n{config}\n\n"
        f"Candidate C code:\n{candidate}\n\n"
        f"Assembly difference (target versus candidate):\n{diff}\n\n"
        "Reason about the mismatch, then return the repaired complete C code."
    )
    return {
        "data_source": source,
        "prompt": [
            {"role": "system", "content": SYSTEM_PROMPT},
            {"role": "user", "content": user_prompt},
        ],
        "reward_model": {"style": "rule", "ground_truth": asm},
        "extra_info": {
            "split": split,
            "config": config,
            "distance": distance,
        },
    }


def gen_coreutils_val_data(task_dir: Path):
    """Build one validation example from generate_asm_diffs.py output."""
    asm_diff = (task_dir / "asm.diff").read_text(encoding="utf-8")
    candidate = rm_config(
        (task_dir / "source.c").read_text(encoding="utf-8")
    ).strip()
    truth_asm = (task_dir / "truth.asm").read_text(encoding="utf-8")
    pred_asm = (task_dir / "pred.asm").read_text(encoding="utf-8")
    simplified_truth = simplify_asm(truth_asm)
    simplified_pred = simplify_asm(pred_asm)
    diff = gen_diff(simplified_truth, simplified_pred)
    distance = edit_dist(simplified_truth, simplified_pred)
    config_line = next(
        (line for line in asm_diff.splitlines() if line.startswith("# config: ")), None
    )
    if config_line is None:
        raise ValueError(f"missing '# config:' header in {task_dir / 'asm.diff'}")
    config = config_line.removeprefix("# config: ").strip()
    user_prompt = (
        f"/no_think\nCompiler configuration:\n{config}\n\n"
        f"Candidate C code:\n{candidate}\n\n"
        f"Assembly difference (target versus candidate):\n{diff}\n\n"
        "Reason about the mismatch, then return the repaired complete C code."
    )
    return {
        "data_source": "coreutils",
        "prompt": [
            {"role": "system", "content": SYSTEM_PROMPT},
            {"role": "user", "content": user_prompt},
        ],
        "reward_model": {"style": "rule", "ground_truth": truth_asm},
        "extra_info": {
            "split": "val",
            "config": config,
            "distance": distance,
            "task": task_dir.name,
        },
    }


def load_coreutils_validation(diff_dir: str, limit: int | None):
    root = Path(diff_dir)
    task_dirs = sorted(
        path for path in root.iterdir()
        if path.is_dir()
        and all(
            (path / name).is_file()
            for name in ("source.c", "truth.asm", "pred.asm", "asm.diff")
        )
    )
    if not task_dirs:
        raise FileNotFoundError(f"no generated asm diffs found under {root}")
    if limit is not None:
        task_dirs = task_dirs[:limit]
    return [gen_coreutils_val_data(path) for path in task_dirs]


def load_records(patterns):
    paths = sorted({p for pattern in patterns for p in glob.glob(pattern)})
    if not paths:
        raise FileNotFoundError(f"no JSON files matched: {patterns}")
    records = []
    for path in paths:
        with open(path, encoding="utf-8") as f:
            values = json.load(f)
        if not isinstance(values, list):
            raise ValueError(f"{path} must contain a JSON array")
        valid = [
            record for record in values
            if isinstance(record, (list, tuple))
            and len(record) >= 6
            and isinstance(record[1], str)
            and isinstance(record[2], str)
            and isinstance(record[3], str)
            and isinstance(record[4], str)
            and record[5] is not None and record[5] > 0
        ]
        records.extend(valid)
        print(
            f"Loaded {len(valid):>7} usable records from {path} "
            f"(skipped {len(values) - len(valid)})"
        )
        break
    return records


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "inputs", nargs="*", default=["../datasets/repair_data/compiled/*.json"],
        help="JSON paths or glob patterns",
    )
    parser.add_argument("--train-size", type=int, default=100000)
    parser.add_argument(
        "--val-size", type=int, default=None,
        help="maximum coreutils validation tasks (default: all)",
    )
    parser.add_argument(
        "--val-diff-dir", default="../../benchmarks/coreutils/.diff",
        help="output directory produced by generate_asm_diffs.py",
    )
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--output-dir", default=".")
    args = parser.parse_args()

    records = load_records(args.inputs)
    random.Random(args.seed).shuffle(records)
    if len(records) < args.train_size:
        raise ValueError(f"need {args.train_size} records, only found {len(records)}")

    train_records = records[: args.train_size]
    val_records = load_coreutils_validation(args.val_diff_dir, args.val_size)
    train_df = pd.DataFrame(
        gen_rl_data(x, "dbench", "train") for x in tqdm(train_records)
    )
    val_df = pd.DataFrame(val_records)
    os.makedirs(args.output_dir, exist_ok=True)
    train_path = os.path.join(args.output_dir, "train.parquet")
    val_path = os.path.join(args.output_dir, "val.parquet")
    train_df.to_parquet(train_path, index=False)
    val_df.to_parquet(val_path, index=False)
    print(f"Wrote {len(train_df)} train rows to {train_path}")
    print(f"Wrote {len(val_df)} validation rows to {val_path}")


if __name__ == "__main__":
    main()
