#!/usr/bin/env bash
set -euo pipefail

# Usage: ./launch.sh [MODEL_PATH] [GPU_COUNT] [MAX_MODEL_LENGTH]


SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "${SCRIPT_DIR}/log"

sbatch "${SCRIPT_DIR}/slurm.sh" \
    "${1:-echo-1.3b}" "${2:-8}" "${3:-12288}"
