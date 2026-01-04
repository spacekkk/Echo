#!/bin/bash
#- Job parameters

#SBATCH -J pdec-sft # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
#SBATCH -t 3-0:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="A100"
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
source /nfs_global/S/bijun/dep/miniforge3/etc/profile.d/conda.sh
conda activate sft
echo $CONDA_DEFAULT_ENV

source /tools/module_env.sh
which nvcc

cd /nfs_global/S/bijun/work/super/PDec/
source env.sh
cd scripts/repair
export WANDB_MODE=offline
export WANDB_DIR=/nfs_global/S/bijun/.wandb_cache
export HF_DATASETS_CACHE=/nfs_global/S/bijun/.hf_datasets_cache
export HF_HOME=/nfs_global/S/bijun/.hf_transformers_cache
export TRITON_CACHE_DIR=/nfs_global/S/bijun/.triton_cache
export OMP_NUM_THREADS=1

export CUDA_HOME=$CONDA_PREFIX
export CPLUS_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$CPLUS_INCLUDE_PATH
export C_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$C_INCLUDE_PATH
export LD_LIBRARY_PATH=$CUDA_HOME/targets/x86_64-linux/lib:$LD_LIBRARY_PATH
export LIBRARY_PATH=$CUDA_HOME/lib:$LIBRARY_PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib:$LD_LIBRARY_PATH

llamafactory-cli train  $1


echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"


