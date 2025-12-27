#!/bin/bash
#- Job parameters

#SBATCH -J mygpu # The job name
#SBATCH -o log/ret-%j.out # Write the standard output to file named 'ret<job_number>.out'
#SBATCH -e log/ret-%j.err # Write the standard error to file named 'ret<job_number>.err'


#SBATCH -p r8nv-gpu-hw
#SBATCH -t 0-24:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="L40"
#SBATCH --qos=gpu-normal
#SBATCH --mem=0
#SBATCH --exclusive

unset http_proxy && unset https_proxy && unset HTTP_PROXY && unset HTTPS_PROXY && unset all_proxy && unset ALL_PROXY
export NCCL_IB_DISABLE=0                          # 0: Using RDMA,        1: Using TCP/IP
export NCCL_P2P_DISABLE=0                         # 0: Using P2P,         1: Not P2P, using cpu forwarding (high latency)
export NCCL_IB_CUDA_SUPPORT=1
export NCCL_NET_GDR_LEVEL=2
export NCCL_IB_HCA="mlx5_0,mlx5_1,mlx5_2,mlx5_3"

echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"

nvidia-smi --format=csv --query-gpu=name,driver_version,power.limit
echo "Use GPU ${CUDA_VISIBLE_DEVICES}$"

source /tools/module_env.sh
module load cluster-tools/v1.0
module load slurm-tools/v1.0
cluster-quota

source /nfs_global/S/bijun/dep/miniforge3/etc/profile.d/conda.sh
conda activate rl
export CUDA_HOME=$CONDA_PREFIX
export CPLUS_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$CPLUS_INCLUDE_PATH
export C_INCLUDE_PATH=$CUDA_HOME/targets/x86_64-linux/include:$C_INCLUDE_PATH
export LD_LIBRARY_PATH=$CUDA_HOME/targets/x86_64-linux/lib:$LD_LIBRARY_PATH
export LIBRARY_PATH=$CONDA_PREFIX/lib:$LIBRARY_PATH
export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:$LD_LIBRARY_PATH
which nvcc


echo "Cleaning old Ray processes..."
srun -w "$head_node" ray stop --force >/dev/null 2>&1 || true
for node in "${nodes_array[@]:1}"; do
    srun -w "$node" ray stop --force >/dev/null 2>&1 || true
done

cd /nfs_global/S/bijun/work/super/PDec/
source env.sh
cd scripts/repair_mt
srun bash train_with_ray.sh

echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"


