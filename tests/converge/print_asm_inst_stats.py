#!/usr/bin/env python3
"""Print assembly-instruction count statistics for selected benchmarks."""

from __future__ import annotations

import statistics
import sys
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parent.parent
sys.path.insert(0, str(REPO_ROOT / "python"))

from echo.utils import get_asm_inst_num  # noqa: E402


BENCHMARK_ASM_DIRS = {
    "exebench": REPO_ROOT / "benchmarks" / "exebench" / ".s",
    "synthesis": REPO_ROOT / "benchmarks" / "synthesis" / ".s",
    "human_eval": REPO_ROOT / "benchmarks" / "human_eval" / ".s",
    "mirai": REPO_ROOT / "benchmarks" / "mirai" / ".asm_all",
}


def instruction_counts(asm_dir: Path) -> list[int]:
    if not asm_dir.is_dir():
        raise FileNotFoundError(f"Assembly directory does not exist: {asm_dir}")

    asm_paths = sorted(asm_dir.glob("*.s"))
    if not asm_paths:
        raise FileNotFoundError(f"No .s files found under: {asm_dir}")

    return [
        get_asm_inst_num(path.read_text(encoding="utf-8"))
        for path in asm_paths
    ]


def main() -> None:
    print(f"{'Benchmark':<12} {'Functions':>9} {'Range':>13} {'Median':>10}")
    print("-" * 48)
    for benchmark, asm_dir in BENCHMARK_ASM_DIRS.items():
        counts = instruction_counts(asm_dir)
        count_range = f"{min(counts)}-{max(counts)}"
        print(
            f"{benchmark:<12} {len(counts):>9} "
            f"{count_range:>13} {statistics.median(counts):>10.2f}"
        )


if __name__ == "__main__":
    main()
