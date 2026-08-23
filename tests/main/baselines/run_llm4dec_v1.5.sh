#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
export MODELS="llm4dec-6.7b-v1.5"
exec "${SCRIPT_DIR}/run_llm4dec_6.7b.sh" "$@"
