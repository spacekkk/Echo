#!/usr/bin/env bash

#SBATCH --job-name=slade-forklift
#SBATCH --output=log/slade-forklift-%j.out
#SBATCH --error=log/slade-forklift-%j.err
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

# Slurm executes a copied batch script from /var/spool/slurmd, so BASH_SOURCE
# does not point at this project once the job starts.  SLURM_SUBMIT_DIR is the
# directory from which sbatch was invoked.  ECHO_TEST_DIR allows callers that
# submit from another directory to specify this directory explicitly.
if [[ -n "${SLURM_JOB_ID:-}" ]]; then
    if [[ -n "${ECHO_TEST_DIR:-}" ]]; then
        SCRIPT_DIR="${ECHO_TEST_DIR}"
    elif [[ -f "${SLURM_SUBMIT_DIR}/run_slade_forklift.sh" ]]; then
        SCRIPT_DIR="${SLURM_SUBMIT_DIR}"
    else
        SCRIPT_DIR="${SLURM_SUBMIT_DIR}/baselines"
    fi
else
    SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
fi

RUN_SCRIPT="${SCRIPT_DIR}/run_slade_forklift.sh"
if [[ ! -f "${RUN_SCRIPT}" ]]; then
    echo "ERROR: ${RUN_SCRIPT} does not exist." >&2
    echo "Submit from tests/main or baselines, or set ECHO_TEST_DIR." >&2
    exit 2
fi

echo "Job ${SLURM_JOB_ID:-local} started on $(hostname) at $(date '+%F %T')"
nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv

srun --ntasks=1 bash "${RUN_SCRIPT}"

echo "Job ${SLURM_JOB_ID:-local} finished at $(date '+%F %T')"
