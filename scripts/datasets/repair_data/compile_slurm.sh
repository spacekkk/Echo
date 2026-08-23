#!/bin/bash
#- Job parameters

#SBATCH -J echo-sample # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
##SBATCH -p r8nv-gpu

#SBATCH -t 0-24:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="Ada"
#SBATCH --qos=gpu-normal
#SBATCH --mem=0
#SBATCH --exclusive

nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit
echo "Use GPU ${CUDA_VISIBLE_DEVICES}$"


unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"


[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"
module load cuda-cudnn/12.4-9.1.1
module load cluster-tools/v1.0
module load slurm-tools/v1.0
cluster-quota

[[ -z "${ECHO_CONDA_SH:-}" ]] || source "${ECHO_CONDA_SH}"
conda deactivate
conda activate rl

cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}"
source env.sh
cd scripts/datasets/repair_data
python compile.py -d $1 -i $2

echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"


