#!/usr/bin/env bash

#SBATCH --job-name=slade-readability
#SBATCH --output=log/slade-readability-%j.out
#SBATCH --error=log/slade-readability-%j.err
#SBATCH --partition=r8nv-gpu-hw
#SBATCH --time=1-00:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --gres=gpu:4
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint=Ada
#SBATCH --qos=gpu-normal
#SBATCH --mem=0

set -euo pipefail

# sbatch runs a spool copy, so resolve files from the submission directory.
SCRIPT_DIR="${PDEC_TEST_DIR:-${SLURM_SUBMIT_DIR}}"
RUN_SCRIPT="${SCRIPT_DIR}/run_gcc12_o3.sh"

if [[ ! -x "${RUN_SCRIPT}" ]]; then
    echo "ERROR: executable not found: ${RUN_SCRIPT}" >&2
    exit 2
fi

echo "Job ${SLURM_JOB_ID} started on $(hostname) at $(date '+%F %T')"
nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv

export METHODS=slade
export BENCHMARKS="human_eval synthesis exebench"
export DEVICE=cuda
export RUN_ID="slade-gcc12-o3-${SLURM_JOB_ID}"
srun --ntasks=1 bash "${RUN_SCRIPT}"

echo "Job ${SLURM_JOB_ID} finished at $(date '+%F %T')"
