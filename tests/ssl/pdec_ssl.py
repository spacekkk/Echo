#!/usr/bin/env python3
"""Run the standard PDec pipeline over the libssl function manifest."""

from __future__ import annotations

import os
import sys
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[2]
TESTS_MAIN = REPO_ROOT / "tests" / "main"
PYTHON_ROOT = REPO_ROOT / "python"
for path in (PYTHON_ROOT, TESTS_MAIN):
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))

import pdec_single  # noqa: E402


def main():
    previous_cwd = Path.cwd()
    try:
        os.chdir(TESTS_MAIN)
        pdec_single.main(["--bench", "libssl", *sys.argv[1:]])
    finally:
        os.chdir(previous_cwd)


if __name__ == "__main__":
    main()
