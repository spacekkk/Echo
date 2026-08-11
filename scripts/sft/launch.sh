#!/bin/bash
set -euo pipefail

mkdir -p log
sbatch slurm.sh "${1:-ds-coder-1.3b.yaml}"
