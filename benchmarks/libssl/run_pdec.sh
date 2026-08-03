#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"

if [[ ! -f "${SCRIPT_DIR}/.binary/libssl.so.3" ]]; then
  echo "Missing .binary/libssl.so.3; run ./build.sh first." >&2
  exit 1
fi
if [[ ! -f "${SCRIPT_DIR}/functions.tsv" ]]; then
  PYTHONPATH="${REPO_ROOT}/python" \
    "${PYTHON:-python3}" \
    "${SCRIPT_DIR}/prepare_functions.py"
fi

cd "${REPO_ROOT}/tests/main"
DEFAULT_CC=gcc-12 \
DEFAULT_CC_FLAG=-O3 \
PYTHONPATH="${REPO_ROOT}/python" \
  "${PYTHON:-python3}" \
  pdec_single.py \
  --bench libssl \
  "$@"

