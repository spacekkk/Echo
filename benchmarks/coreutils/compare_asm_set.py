#!/usr/bin/env python3
"""Count coreutils function assemblies present in an assembly pickle set."""

from __future__ import annotations

import argparse
import pickle
import shutil
import sys
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_PICKLE = Path(
    "/nfs_global/S/bijun/work/super/PDec/scripts/sft/exebench_asm_set.pkl"
)


def canonicalize(asm: str) -> str:
    """Normalize line endings and ignore only newline characters at EOF."""
    return asm.replace("\r\n", "\n").replace("\r", "\n").rstrip("\n")


def data_part(asm: str) -> str | None:
    """Split data exactly where pdec.utils.simplify_asm splits it."""
    lines = asm.splitlines(keepends=True)
    for index, line in enumerate(lines):
        if line.startswith(("CONSTANTS", "DATA")):
            return "".join(lines[index:])
    return None


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Compare every function assembly in .asm_all with the strings in "
            "exebench_asm_set.pkl."
        )
    )
    parser.add_argument(
        "--asm-dir",
        type=Path,
        default=SCRIPT_DIR / ".asm_all",
        help="directory containing per-function assembly files (default: .asm_all)",
    )
    parser.add_argument(
        "--pickle",
        type=Path,
        default=DEFAULT_PICKLE,
        help="pickle file containing a set of assembly strings",
    )
    parser.add_argument(
        "--strict",
        action="store_true",
        help="compare strings exactly, including final newline characters",
    )
    parser.add_argument(
        "--part",
        choices=("whole", "data"),
        default="whole",
        help=(
            "compare whole assemblies or only their CONSTANTS/DATA part "
            "(default: whole)"
        ),
    )
    parser.add_argument(
        "--show-matched",
        action="store_true",
        help="print the path of every matched assembly",
    )
    parser.add_argument(
        "--show-unmatched",
        action="store_true",
        help="print the path of every unmatched assembly",
    )
    parser.add_argument(
        "--dump-dir",
        type=Path,
        help="copy every matched complete assembly file into this directory",
    )
    return parser.parse_args()


def fail(message: str) -> None:
    print(f"error: {message}", file=sys.stderr)
    raise SystemExit(2)


def main() -> None:
    args = parse_args()
    if not args.asm_dir.is_dir():
        fail(f"assembly directory does not exist: {args.asm_dir}")
    if not args.pickle.is_file():
        fail(f"pickle file does not exist: {args.pickle}")

    # Pickle is executable data; this script assumes the configured file is trusted.
    with args.pickle.open("rb") as stream:
        reference = pickle.load(stream)
    if not isinstance(reference, set):
        fail(f"pickle contains {type(reference).__name__}, expected set")
    if not all(isinstance(item, str) for item in reference):
        fail("pickle set contains non-string elements")

    normalize = (lambda text: text) if args.strict else canonicalize
    reference_assemblies = len(reference)
    if args.part == "data":
        reference_parts = set()
        reference_with_part = 0
        for item in reference:
            part = data_part(item)
            if part is not None:
                reference_with_part += 1
                reference_parts.add(normalize(part))
        reference = reference_parts
    else:
        reference_with_part = reference_assemblies
        if not args.strict:
            reference = {normalize(item) for item in reference}

    asm_paths = sorted(args.asm_dir.glob("*.s"))
    if not asm_paths:
        fail(f"no .s files found in {args.asm_dir}")

    matched: list[Path] = []
    unmatched: list[Path] = []
    skipped: list[Path] = []
    core_parts: list[str] = []
    matched_part_values: set[str] = set()
    for path in asm_paths:
        try:
            asm = path.read_text(encoding="utf-8")
        except UnicodeDecodeError as exc:
            fail(f"{path} is not valid UTF-8: {exc}")
        part = data_part(asm) if args.part == "data" else asm
        if part is None:
            skipped.append(path)
            continue
        normalized_part = normalize(part)
        core_parts.append(normalized_part)
        if normalized_part in reference:
            matched.append(path)
            matched_part_values.add(normalized_part)
        else:
            unmatched.append(path)

    if args.show_matched:
        for path in matched:
            print(f"MATCHED\t{path}")
    if args.show_unmatched:
        for path in unmatched:
            print(f"UNMATCHED\t{path}")
    if args.dump_dir is not None:
        args.dump_dir.mkdir(parents=True, exist_ok=True)
        for path in matched:
            shutil.copy2(path, args.dump_dir / path.name)

    eligible = len(matched) + len(unmatched)
    print(f"assembly files: {len(asm_paths)}")
    if args.part == "data":
        print(f"assemblies with data: {eligible}")
        print(f"assemblies without data (ignored): {len(skipped)}")
        print(f"unique coreutils data parts: {len(set(core_parts))}")
        print(f"reference assemblies with data: {reference_with_part}")
        print(f"unique reference data parts: {len(reference)}")
    else:
        print(f"reference set entries: {reference_assemblies}")
    print(f"matched: {len(matched)}")
    print(f"unmatched: {len(unmatched)}")
    print(f"match rate: {len(matched) / eligible:.2%}")
    if args.part == "data":
        print(f"unique matched data parts: {len(matched_part_values)}")
    if args.dump_dir is not None:
        print(f"dumped matched files to: {args.dump_dir}")


if __name__ == "__main__":
    main()
