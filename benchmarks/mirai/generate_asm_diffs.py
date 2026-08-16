#!/usr/bin/env python3
"""Generate readable assembly diffs for the best prediction of each task.

The PDec record contains the ground-truth disassembly and the disassembly
obtained after compiling each prediction with the task's evaluation config.
Using the record avoids rerunning Ghidra while preserving the exact assembly
pair on which the reported edit distance was computed.
"""

from __future__ import annotations

import argparse
import difflib
import json
import shutil
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_RECORD = (
    SCRIPT_DIR
  # / "../../tests/main/records/coreutils_pdec-1.3b_10_1_nd.json"
  # / "../../tests/main/records/coreutils_pdec-1.3b_10_1_pdec-1.3b_2_3_repair.json"
  # / "/nfs_global/S/bijun/work/super/PDec/scripts/decompile/records/coreutils_pdec-1.3b_10_10_pdec-1.3b_2_10_repair.json"
  # / "/nfs_global/S/bijun/work/super/PDec/scripts/decompile/records/coreutils_pdec-1.3b_pipeline_10_10_3.json"
    / "/nfs_global/S/bijun/work/super/PDec/scripts/decompile/records/mirai_built_pdec-l_pipeline_1_0_0.phase_3.json"
).resolve()


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--record", type=Path, default=DEFAULT_RECORD)
    parser.add_argument("--decompile-dir", type=Path, default=SCRIPT_DIR / ".decompile")
    parser.add_argument("--output-dir", type=Path, default=SCRIPT_DIR / ".diff")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    records = json.loads(args.record.read_text(encoding="utf-8"))

    if args.output_dir.exists():
        shutil.rmtree(args.output_dir)
    args.output_dir.mkdir(parents=True)

    rows: list[tuple[float, str, str]] = []
    missing = []

    for source_path in sorted(args.decompile_dir.glob("*.c")):
        task_name = source_path.stem
        record = records.get(task_name)
        if record is None:
            missing.append(f"{task_name}: task absent from record")
            continue

        predictions = record.get("preds", [])
        assemblies = record.get("asms", [])
        distances = record.get("dists", [])
        if not (len(predictions) == len(assemblies) == len(distances)):
            missing.append(f"{task_name}: record arrays have different lengths")
            continue

        candidates = [
            (distance, index)
            for index, (prediction, distance) in enumerate(
                zip(predictions, distances)
            )
            if prediction is not None and distance is not None
        ]
        if not candidates:
            missing.append(f"{task_name}: no prediction with a valid distance")
            continue

        _, index = min(candidates)
        source = predictions[index]
        truth_asm = record["gt_asm"]
        pred_asm = assemblies[index]
        distance = distances[index]
        config = record.get("config") or "(unknown)"

        task_dir = args.output_dir / task_name
        task_dir.mkdir()
        (task_dir / "truth.asm").write_text(
            truth_asm.rstrip() + "\n", encoding="utf-8"
        )

        if pred_asm is None:
            status = "COMPILE_FAILED"
            pred_text = "[prediction did not compile/disassemble]\n"
            diff_text = (
                f"--- pred.asm ({status})\n"
                f"+++ truth.asm\n"
                + "".join(f"+{line}\n" for line in truth_asm.splitlines())
            )
        else:
            status = "OK"
            pred_text = pred_asm.rstrip() + "\n"
            diff_text = "".join(
                difflib.unified_diff(
                    pred_text.splitlines(keepends=True),
                    (truth_asm.rstrip() + "\n").splitlines(keepends=True),
                    fromfile="pred.asm",
                    tofile="truth.asm",
                )
            )

        (task_dir / "pred.asm").write_text(pred_text, encoding="utf-8")
        header = (
            f"# task: {task_name}\n"
            f"# config: {config}\n"
            f"# normalized_character_edit_distance: {distance:.4f}\n"
            f"# status: {status}\n\n"
        )
        (task_dir / "asm.diff").write_text(header + diff_text, encoding="utf-8")
        (task_dir / "source.c").write_text(source, encoding="utf-8")
        rows.append((distance, task_name, status))

    rows.sort(reverse=True)
    summary = [
        "distance\tstatus\ttask",
        *(f"{distance:.4f}\t{status}\t{task}" for distance, task, status in rows),
    ]
    (args.output_dir / "SUMMARY.tsv").write_text(
        "\n".join(summary) + "\n", encoding="utf-8"
    )
    (args.output_dir / "README.txt").write_text(
        "Each task directory contains truth.asm, pred.asm, and asm.diff.\n"
        "The source and predicted assembly use the same record candidate with\n"
        "the smallest distance (the earliest candidate wins a tie).\n"
        "The diff direction is pred.asm -> truth.asm.\n"
        "Distance is character-level Levenshtein distance normalized by the\n"
        "longer assembly string plus one, matching pdec.utils.edit_dist().\n"
        f"Evaluation record: {args.record}\n",
        encoding="utf-8",
    )

    print(f"Generated {len(rows)} task diffs under {args.output_dir}")
    if missing:
        print(f"Skipped {len(missing)} tasks:")
        for message in missing:
            print(f"  {message}")


if __name__ == "__main__":
    main()
