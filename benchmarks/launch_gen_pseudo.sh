#!/usr/bin/env bash
# Submit with: bash launch_gen_pseudo.sh
# One Slurm job reserves four nodes and runs one compiler configuration per node.
#SBATCH --job-name=echo-pseudo
#SBATCH --partition=r8cpu
#SBATCH --qos=cpu-normal
#SBATCH --time=1-00:00:00
#SBATCH --nodes=4
#SBATCH --ntasks=4
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=32
#SBATCH --output=pseudo_logs/%j.launch.out
#SBATCH --error=pseudo_logs/%j.launch.err

set -eo pipefail

if [[ -n "${SLURM_JOB_ID:-}" ]]; then
    # Slurm executes a spooled copy of this script, so BASH_SOURCE points under
    # /var/spool/slurmd rather than at the checkout.
    SCRIPT_DIR="$(cd -- "${SLURM_SUBMIT_DIR:?SLURM_SUBMIT_DIR is required}" && pwd)"
else
    SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
fi
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

if [[ -z "${SLURM_JOB_ID:-}" ]]; then
    mkdir -p "$SCRIPT_DIR/pseudo_logs"
    exec sbatch "$SCRIPT_DIR/launch_gen_pseudo.sh"
fi

if [[ "${1:-}" != "--worker" ]]; then
    mkdir -p "$SCRIPT_DIR/pseudo_logs"
    exec srun \
        --nodes=4 \
        --ntasks=4 \
        --ntasks-per-node=1 \
        --cpus-per-task=32 \
        --output="$SCRIPT_DIR/pseudo_logs/%j_%t.out" \
        --error="$SCRIPT_DIR/pseudo_logs/%j_%t.err" \
        bash "$SCRIPT_DIR/launch_gen_pseudo.sh" --worker
fi

COMPILERS=("gcc-12" "gcc-12" "gcc-12" "clang-14")
FLAGS=("-O1" "-O2" "-O3" "-O3")
BENCHMARKS=("synthesis" "exebench" "human_eval")

TASK_ID="${SLURM_PROCID:?SLURM_PROCID is required for worker tasks}"
DEFAULT_CC="${COMPILERS[$TASK_ID]}"
DEFAULT_CC_FLAG="${FLAGS[$TASK_ID]}"
export DEFAULT_CC DEFAULT_CC_FLAG
export NUM_WORKERS="${SLURM_CPUS_PER_TASK:-32}"

: "${ECHO_CONDA_SH:?Set ECHO_CONDA_SH to conda.sh}"
[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"
source "${ECHO_CONDA_SH}"
conda activate rl
source "$REPO_DIR/env.sh"

# env.sh supplies defaults, so restore this worker's selected configuration.
export DEFAULT_CC="${COMPILERS[$TASK_ID]}"
export DEFAULT_CC_FLAG="${FLAGS[$TASK_ID]}"

CONFIG_NAME="${DEFAULT_CC}_${DEFAULT_CC_FLAG#-}"
PSEUDO_DIR=".${CONFIG_NAME}_pseudo"
SCRATCH_ROOT="${SLURM_TMPDIR:-/tmp}/echo-pseudo-${SLURM_JOB_ID}-${TASK_ID}"
mkdir -p "$SCRATCH_ROOT"
trap 'rm -rf -- "$SCRATCH_ROOT"' EXIT

echo "[$(date --iso-8601=seconds)] host=$(hostname) config=$DEFAULT_CC $DEFAULT_CC_FLAG"

for benchmark in "${BENCHMARKS[@]}"; do
    work_dir="$SCRATCH_ROOT/$benchmark"
    mkdir -p "$work_dir"

    # Copy benchmark inputs and scripts, excluding outputs from previous runs.
    rsync -a \
        --exclude='/.*' \
        --exclude='__pycache__/' \
        "$SCRIPT_DIR/$benchmark/" "$work_dir/"

    echo "[$(date --iso-8601=seconds)] generating $benchmark binaries"
    (cd "$work_dir" && python gen_binary.py)

    echo "[$(date --iso-8601=seconds)] generating $benchmark pseudo code"
    (cd "$work_dir" && python gen_pseudo.py)

    mkdir -p "$SCRIPT_DIR/$benchmark/$PSEUDO_DIR"
    rsync -a "$work_dir/$PSEUDO_DIR/" "$SCRIPT_DIR/$benchmark/$PSEUDO_DIR/"
    echo "[$(date --iso-8601=seconds)] saved $benchmark/$PSEUDO_DIR"
done

echo "[$(date --iso-8601=seconds)] completed config=$DEFAULT_CC $DEFAULT_CC_FLAG"
