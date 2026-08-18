#!/usr/bin/env bash
#SBATCH --job-name=llm4dec-converge
#SBATCH --output=log/llm4dec-converge-%j.out
#SBATCH --error=log/llm4dec-converge-%j.err
#SBATCH --partition=r8cpu
#SBATCH --qos=cpu-normal
#SBATCH --time=1-00:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=0

set -euo pipefail
test_dir="${SLURM_SUBMIT_DIR:-$(pwd)}"
repo_root="$(cd -- "${test_dir}/../.." && pwd)"

set +u
source /nfs_global/S/bijun/dep/miniforge3/etc/profile.d/conda.sh
conda deactivate
conda activate rl
source "${repo_root}/env.sh"
set -u

unset HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy
export NO_PROXY="10.200.80.11,10.200.80.17${NO_PROXY:+,${NO_PROXY}}"
export no_proxy="${NO_PROXY}"
export DEFAULT_CC="gcc-12"
export DEFAULT_CC_FLAG="-O3"

wait_for_server() {
    local server="$1"
    for _ in $(seq 1 120); do
        if curl --silent --fail --max-time 2 "http://${server}:8000/health" >/dev/null; then
            return 0
        fi
        sleep 5
    done
    echo "server did not become healthy: ${server}:8000" >&2
    return 1
}

cd "${test_dir}"
specs=(
    "llm4dec-6.7b-v1.5 10.200.80.11"
    "llm4dec-1.3b-v1.5 10.200.80.17"
)
if [[ -n "${ONLY_MODEL:-}" ]]; then
    case "${ONLY_MODEL}" in
        llm4dec-6.7b-v1.5) specs=("llm4dec-6.7b-v1.5 10.200.80.11") ;;
        llm4dec-1.3b-v1.5) specs=("llm4dec-1.3b-v1.5 10.200.80.17") ;;
        *) echo "unknown ONLY_MODEL: ${ONLY_MODEL}" >&2; exit 2 ;;
    esac
fi
for spec in "${specs[@]}"
do
    read -r model server <<< "${spec}"
    wait_for_server "${server}"
    python3 "${repo_root}/scripts/decompile/decompile_llm4dec.py" \
        --name "${model}" \
        --server "${server}" \
        --bench human_eval \
        --repeat 10 \
        --round 10 \
        --temperature 1
done
