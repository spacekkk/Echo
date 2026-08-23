#!/bin/bash
#- Job parameters

#SBATCH -J echo-sft # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
#SBATCH -t 3-0:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="L40S"
#SBATCH --qos=gpu-long
#SBATCH --mem=0
#SBATCH --exclusive

nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit
echo "Use GPU ${CUDA_VISIBLE_DEVICES}$"


unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY
export NCCL_IB_DISABLE=0                          # 0: Using RDMA,        1: Using TCP/IP
export NCCL_P2P_DISABLE=0                         # 0: Using P2P,         1: Not P2P, using cpu forwarding (high latency)
export NCCL_IB_CUDA_SUPPORT=1
export NCCL_NET_GDR_LEVEL=2
export NCCL_IB_HCA="mlx5_0,mlx5_1,mlx5_2,mlx5_3"

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"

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

llamafactory-cli train  $1


echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"


