#!/usr/bin/env bash
#- Job parameters

#SBATCH -J echo-vllm # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
#SBATCH -t 0-24:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
##SBATCH --constraint="L40"
##SBATCH --constraint="A100|L40S"
#SBATCH --qos=gpu-normal
#SBATCH --mem=0
#SBATCH --exclusive

set -euo pipefail

nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit
echo "Use GPU ${CUDA_VISIBLE_DEVICES}$"


unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"


if [[ -n "${SLURM_JOB_ID:-}" ]]; then
    MODEL_SCRIPT_DIR="${ECHO_MODEL_SCRIPT_DIR:-${SLURM_SUBMIT_DIR}}"
else
    MODEL_SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
fi

export ECHO_REPO_ROOT="${ECHO_REPO_ROOT:-$(cd -- "${MODEL_SCRIPT_DIR}/.." && pwd)}"
source "${ECHO_REPO_ROOT}/env.sh"

[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"
if [[ -n "${ECHO_CONDA_SH:-}" ]]; then
    source "${ECHO_CONDA_SH}"
    conda activate "${ECHO_CONDA_ENV:-rl}"
fi
export LD_LIBRARY_PATH="${CONDA_PREFIX:+${CONDA_PREFIX}/lib:}${LD_LIBRARY_PATH:-}"

cd "${ECHO_REPO_ROOT}/models"
./vllm.sh "${1:?model path is required}" "${2:?GPU count is required}" \
    "${3:?maximum model length is required}"

echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"
