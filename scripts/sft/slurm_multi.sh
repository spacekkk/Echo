#!/bin/bash
#- Job parameters

#SBATCH -J echo-sft-small # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
#SBATCH -t 1-00:00:00
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="A30"
#SBATCH --qos=gpu-normal
#SBATCH --mem=0
#SBATCH --exclusive

# Conda deactivate hooks in the pre-existing environment are not nounset-safe.
set -eo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: sbatch slurm.sh <train-config.yaml>" >&2
    exit 2
fi

TRAIN_CONFIG=$(realpath "$1")
MASTER_ADDR=$(scontrol show hostnames "$SLURM_JOB_NODELIST" | head -n 1)
MASTER_PORT=$((20000 + SLURM_JOB_ID % 10000))

export TRAIN_CONFIG MASTER_ADDR MASTER_PORT
export NNODES="$SLURM_NNODES"
export NPROC_PER_NODE=8
export FORCE_TORCHRUN=1

srun --ntasks="$SLURM_NNODES" --ntasks-per-node=1 \
    nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit


unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY
export NCCL_IB_DISABLE=0                          # 0: Using RDMA,        1: Using TCP/IP
export NCCL_P2P_DISABLE=0                         # 0: Using P2P,         1: Not P2P, using cpu forwarding (high latency)
export NCCL_IB_CUDA_SUPPORT=1
export NCCL_NET_GDR_LEVEL=2
export NCCL_IB_HCA="mlx5_0,mlx5_1,mlx5_2,mlx5_3"

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Nodes: $(scontrol show hostnames "$SLURM_JOB_NODELIST" | tr '\n' ' ')"
echo "Distributed setup: ${NNODES} nodes x ${NPROC_PER_NODE} GPUs (world size $((NNODES * NPROC_PER_NODE)))"
echo "Rendezvous: ${MASTER_ADDR}:${MASTER_PORT}"
echo "Config: ${TRAIN_CONFIG}"

which conda
[[ -z "${ECHO_CONDA_SH:-}" ]] || source "${ECHO_CONDA_SH}"
conda activate sft
echo $CONDA_DEFAULT_ENV

[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"
which nvcc

cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}"
source env.sh
cd scripts/sft
export WANDB_MODE=offline
export WANDB_DIR=${ECHO_CACHE_ROOT:-${ECHO_REPO_ROOT}/.cache}/wandb
export HF_DATASETS_CACHE=${ECHO_CACHE_ROOT:-${ECHO_REPO_ROOT}/.cache}/datasets
export HF_HOME=${ECHO_CACHE_ROOT:-${ECHO_REPO_ROOT}/.cache}/huggingface
export TRITON_CACHE_DIR=${ECHO_CACHE_ROOT:-${ECHO_REPO_ROOT}/.cache}/triton
export OMP_NUM_THREADS=1

export CUDA_HOME=$CONDA_PREFIX
export CPLUS_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$CPLUS_INCLUDE_PATH
export C_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$C_INCLUDE_PATH
export LD_LIBRARY_PATH=$CUDA_HOME/targets/x86_64-linux/lib:$LD_LIBRARY_PATH
export LIBRARY_PATH=$CUDA_HOME/lib:$LIBRARY_PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib:$LD_LIBRARY_PATH

srun --ntasks="$SLURM_NNODES" --ntasks-per-node=1 --kill-on-bad-exit=1 \
    bash -c '
        set -euo pipefail
        export NODE_RANK="$SLURM_PROCID"
        echo "[$(hostname)] node rank ${NODE_RANK}/${NNODES}, GPUs: ${CUDA_VISIBLE_DEVICES:-all}"
        exec llamafactory-cli train "$TRAIN_CONFIG"
    '


echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"
