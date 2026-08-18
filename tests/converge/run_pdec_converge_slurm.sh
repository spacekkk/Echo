#!/usr/bin/env bash
#SBATCH --job-name=pdec-converge
#SBATCH --output=log/pdec-converge-%j.out
#SBATCH --error=log/pdec-converge-%j.err
#SBATCH --partition=r8cpu
#SBATCH --qos=cpu-normal
#SBATCH --time=1-00:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=0

set -euo pipefail

if [[ $# -ne 4 ]]; then
    echo "usage: $0 SERVER PHASE1 PHASE2 KNOWN_CONFIGS(0|1)" >&2
    exit 2
fi

server="$1"
phase1="$2"
phase2="$3"
known_configs="$4"

test_dir="${SLURM_SUBMIT_DIR:-$(pwd)}"
repo_root="$(cd -- "${test_dir}/../.." && pwd)"

set +u
source /nfs_global/S/bijun/dep/miniforge3/etc/profile.d/conda.sh
conda deactivate
conda activate rl
source "${repo_root}/env.sh"
set -u

unset HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy
export NO_PROXY="${server#http://}${NO_PROXY:+,${NO_PROXY}}"
export no_proxy="${NO_PROXY}"
export DEFAULT_CC="gcc-12"
export DEFAULT_CC_FLAG="-O3"

args=(
    "${repo_root}/scripts/decompile/decompile_pdec.py"
    --bench human_eval
    --phase-1-rounds "${phase1}"
    --phase-2-rounds "${phase2}"
    --phase-3-rounds 0
    --jobs "${SLURM_CPUS_PER_TASK}"
    --server "http://${server#http://}"
)
if [[ "${known_configs}" == 1 ]]; then
    args+=(--known-configs)
fi

cd "${test_dir}"
python3 "${args[@]}"
