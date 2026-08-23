#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"

if [[ ! -f "${SCRIPT_DIR}/functions.tsv" ]]; then
  echo "Missing functions.tsv; run ./build.sh and prepare_functions.py first." >&2
  exit 1
fi

cd "${REPO_ROOT}/tests/main"
DEFAULT_CC=gcc-12 \
DEFAULT_CC_FLAG=-O2 \
PYTHONPATH="${REPO_ROOT}/python" \
  "${PYTHON:-python3}" \
  echo_single.py \
  --bench mirai_built \
  "$@"
