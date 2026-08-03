#!/usr/bin/env python3
"""Discover anonymous functions in the stripped libssl benchmark image."""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]
PYTHON_ROOT = REPO_ROOT / "python"
if str(PYTHON_ROOT) not in sys.path:
    sys.path.insert(0, str(PYTHON_ROOT))

from pdec.disassembler import DisAssembler  # noqa: E402


DEFAULT_NAME_PATTERN = r"^(?:FUN|FUNC)_[0-9A-Fa-f]+$"


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Use Ghidra to discover anonymous FUN_xxx/FUNC_xxx functions "
            "inside stripped libssl.so.3 and write functions.tsv."
        )
    )
    parser.add_argument(
        "--binary",
        type=Path,
        default=SCRIPT_DIR / ".binary" / "libssl.so.3",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=SCRIPT_DIR / "functions.tsv",
    )
    parser.add_argument(
        "--name-regex",
        default=DEFAULT_NAME_PATTERN,
    )
    parser.add_argument(
        "--limit",
        type=int,
        default=0,
        help="Write at most this many functions; zero means all.",
    )
    args = parser.parse_args()

    binary = args.binary.expanduser().resolve()
    if not binary.is_file():
        raise FileNotFoundError(binary)
    if args.limit < 0:
        parser.error("--limit must be non-negative")

    pattern = re.compile(args.name_regex)
    ghidra_root = REPO_ROOT / "thirdparty" / "ghidra_11.4.2_PUBLIC"
    functions = DisAssembler(
        ghidra_root=str(ghidra_root),
    ).discover_functions(str(binary))
    selected = [
        function
        for function in functions
        if pattern.fullmatch(function["name"])
    ]
    selected.sort(key=lambda function: function["entry"])
    if args.limit:
        selected = selected[: args.limit]
    if not selected:
        raise RuntimeError(
            f"No functions matched {args.name_regex!r} in {binary}"
        )

    try:
        binary_rel = binary.relative_to(SCRIPT_DIR)
    except ValueError as exc:
        raise ValueError(
            f"Benchmark binary must be under {SCRIPT_DIR}: {binary}"
        ) from exc

    output = args.output.expanduser().resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", encoding="utf-8") as stream:
        stream.write(
            "# task_name\tbinary\tfunction_name\tentry\tbody_ranges\n"
        )
        for function in selected:
            ranges = ",".join(
                f"{start:#x}-{end:#x}"
                for start, end in function["ranges"]
            )
            stream.write(
                f"{function['name']}\t{binary_rel.as_posix()}\t"
                f"{function['name']}\t{function['entry']:#x}\t"
                f"{ranges}\n"
            )

    print(f"Discovered functions : {len(functions)}")
    print(f"Anonymous functions  : {len(selected)}")
    print(f"Manifest             : {output}")


if __name__ == "__main__":
    main()

