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
#SBATCH --constraint="L40"
#SBATCH --qos=gpu-long
#SBATCH --mem=0
#SBATCH --exclusive

nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit
echo "Use GPU ${CUDA_VISIBLE_DEVICES}$"


unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"


source /tools/module_env.sh
module load cuda-cudnn/12.4-9.1.1
module load cluster-tools/v1.0
module load slurm-tools/v1.0
cluster-quota

source /nfs_global/S/bijun/dep/miniforge3/etc/profile.d/conda.sh
conda deactivate
conda activate rlpdec

cd /nfs_global/S/bijun/work/super/PDec/
source env.sh
cd scripts/rl/sft_scripts
export WANDB_MODE=offline
export WANDB_DIR=/nfs_global/S/bijun/.wandb_cache
export TRITON_CACHE_DIR=/nfs_global/S/bijun/.triton_cache
export HF_DATASETS_CACHE=/nfs_global/S/bijun/.hf_datasets_cache
export HF_HOME=/nfs_global/S/bijun/.hf_transformers_cache

./train.sh

echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"


