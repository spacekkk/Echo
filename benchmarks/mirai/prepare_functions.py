#!/usr/bin/env python3
"""Run the shared stripped-ELF function preparation pipeline here."""

import os
import runpy
from pathlib import Path


HERE = Path(__file__).resolve().parent
os.environ["PDEC_BENCHMARK_DIR"] = str(HERE)
runpy.run_path(str(HERE.parent / "coreutils_built" / "prepare_functions.py"), run_name="__main__")
