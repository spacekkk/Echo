#!/usr/bin/env python3

from __future__ import annotations

import argparse
import difflib
import json
import os
import shutil
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

from echo.compiler import Compiler
from echo.configs import (
    Config,
    config_from_environment,
    infer_or_sample_config,
    prediction_configs,
)
from echo.disassembler import DisAssembler
from echo.utils import edit_dist, get_asm_inst_num
from tqdm import tqdm


CONTEXT_TRUNCATION_INST = 500


def load_manifest(path: Path):
    tasks = {}

    with path.open(encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line or line.startswith("#"):
                continue

            name, binary, func, entry, ranges_text = line.split("\t")

            tasks[name] = {
                "binary": str((path.parent / binary).resolve()),
                "func_name": func,
                "entry": int(entry, 0),
                "ranges": [
                    tuple(int(x, 0) for x in r.split("-", 1))
                    for r in ranges_text.split(",")
                ],
            }

    return tasks


def normalize_target(asm):
    lines = asm.splitlines()
    if lines:
        lines[0] = "func0"
    return "\n".join(lines).rstrip("\n")


def get_default_config(code, config_text):
    if config_text:
        config = Config()
        config.from_str(config_text)
        return config

    try:
        return config_from_environment()[0]
    except KeyError:
        return infer_or_sample_config(code)


def config_text(config):
    try:
        return config.to_str()
    except Exception:
        return str(config)


def evaluate_one(item):
    task_name, info, source_path, config_str, max_inst = item

    try:
        # Target
        truth_asm = DisAssembler(
            data_info=True,
            func_name=info["func_name"],
            func_entry=info["entry"],
            func_ranges=info["ranges"],
            infer_bound=True,
        ).apply(info["binary"])

        if truth_asm is None:
            return {
                "task": task_name,
                "error": "target disassembly failed",
            }

        truth_asm = normalize_target(truth_asm)
        target_inst = get_asm_inst_num(truth_asm)

        if target_inst >= max_inst:
            return {
                "task": task_name,
                "skip": "large",
            }

        code = Path(source_path).read_text(encoding="utf-8")

        default_config = get_default_config(
            code,
            config_str,
        )

        compiler = Compiler()
        best = None

        for candidate_config in prediction_configs(
            code,
            default_config,
        ):
            try:
                pred_asm = compiler.apply(
                    code,
                    candidate_config,
                    strip=True,
                )
            except Exception:
                pred_asm = None

            if pred_asm is None:
                continue

            distance = edit_dist(
                truth_asm,
                pred_asm,
            )

            if best is None or distance < best[0]:
                best = (
                    distance,
                    pred_asm,
                    candidate_config,
                )

            if distance == 0:
                break

        if best is None:
            return {
                "task": task_name,
                "error": "prediction compilation failed",
            }

        distance, pred_asm, best_config = best

        if distance == 0:
            return {
                "task": task_name,
                "skip": "match",
            }

        return {
            "task": task_name,
            "distance": distance,
            "target_inst": target_inst,
            "pred_inst": get_asm_inst_num(pred_asm),
            "truth_asm": truth_asm,
            "pred_asm": pred_asm,
            "source": code,
            "config": config_text(best_config),
        }

    except Exception as exc:
        return {
            "task": task_name,
            "error": repr(exc),
        }


def parse_args():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--manifest",
        type=Path,
        default=Path("functions.tsv"),
    )

    parser.add_argument(
        "--decompile-dir",
        type=Path,
        default=Path(".decompile"),
    )

    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path(".diff"),
    )

    parser.add_argument(
        "--max-inst",
        type=int,
        default=CONTEXT_TRUNCATION_INST,
    )

    parser.add_argument(
        "-j",
        "--jobs",
        type=int,
        default=None,
    )

    return parser.parse_args()


def main():
    args = parse_args()

    manifest = load_manifest(args.manifest)

    configs = {}
    configs_path = args.decompile_dir / ".configs.json"

    if configs_path.is_file():
        configs = json.loads(
            configs_path.read_text(encoding="utf-8")
        )

    if args.output_dir.exists():
        shutil.rmtree(args.output_dir)

    args.output_dir.mkdir(parents=True)

    work = []
    missing = []

    for source_path in sorted(
        args.decompile_dir.glob("*.c")
    ):
        task_name = source_path.stem

        if ".hyp" in task_name:
            continue

        info = manifest.get(task_name)

        if info is None:
            missing.append(
                f"{task_name}: task absent from manifest"
            )
            continue

        work.append(
            (
                task_name,
                info,
                str(source_path),
                configs.get(task_name),
                args.max_inst,
            )
        )

    with ProcessPoolExecutor(
        max_workers=args.jobs,
    ) as executor:
        results = list(
            tqdm(
                executor.map(
                    evaluate_one,
                    work,
                    chunksize=1,
                ),
                total=len(work),
                desc="Generating diffs",
            )
        )

    rows = []
    skipped_match = 0
    skipped_large = 0

    for result in results:
        task_name = result["task"]

        if result.get("skip") == "match":
            skipped_match += 1
            continue

        if result.get("skip") == "large":
            skipped_large += 1
            continue

        if result.get("error"):
            missing.append(
                f"{task_name}: {result['error']}"
            )
            continue

        distance = result["distance"]
        truth_asm = result["truth_asm"]
        pred_asm = result["pred_asm"]
        target_inst = result["target_inst"]
        pred_inst = result["pred_inst"]

        task_dir = args.output_dir / task_name
        task_dir.mkdir()

        truth_text = truth_asm.rstrip() + "\n"
        pred_text = pred_asm.rstrip() + "\n"

        diff_text = "".join(
            difflib.unified_diff(
                pred_text.splitlines(keepends=True),
                truth_text.splitlines(keepends=True),
                fromfile="pred.asm",
                tofile="truth.asm",
            )
        )

        header = (
            f"# task: {task_name}\n"
            f"# config: {result['config']}\n"
            f"# target_instruction_count: {target_inst}\n"
            f"# recompiled_instruction_count: {pred_inst}\n"
            f"# normalized_character_edit_distance: {distance:.4f}\n"
            f"# status: OK\n\n"
        )

        (task_dir / "truth.asm").write_text(
            truth_text,
            encoding="utf-8",
        )

        (task_dir / "pred.asm").write_text(
            pred_text,
            encoding="utf-8",
        )

        (task_dir / "asm.diff").write_text(
            header + diff_text,
            encoding="utf-8",
        )

        (task_dir / "source.c").write_text(
            result["source"],
            encoding="utf-8",
        )

        rows.append(
            (
                distance,
                task_name,
                target_inst,
                pred_inst,
            )
        )

    rows.sort(reverse=True)

    summary = [
        "distance\ttarget_inst\tpred_inst\ttask",
        *[
            f"{dist:.4f}\t{target}\t{pred}\t{name}"
            for dist, name, target, pred in rows
        ],
    ]

    (args.output_dir / "SUMMARY.tsv").write_text(
        "\n".join(summary) + "\n",
        encoding="utf-8",
    )

    (args.output_dir / "README.txt").write_text(
        "Predictions are compiled directly from .decompile/*.c.\n"
        "Targets are regenerated from functions.tsv and the original binaries.\n"
        "All prediction_configs() candidates are tried and the minimum-distance "
        "candidate is selected.\n"
        "Exact matches are excluded.\n"
        f"Cases with target instruction count >= {args.max_inst} are excluded.\n"
        "The diff direction is pred.asm -> truth.asm.\n",
        encoding="utf-8",
    )

    print()
    print(f"Generated             : {len(rows)}")
    print(f"Skipped exact matches : {skipped_match}")
    print(f"Skipped >={args.max_inst} inst   : {skipped_large}")
    print(f"Invalid/missing       : {len(missing)}")

    if missing:
        print("\n===== Missing =====")
        for message in missing:
            print(message)


if __name__ == "__main__":
    main()