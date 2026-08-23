#!/bin/bash
#SBATCH -J iris-cpu
#SBATCH -o log/ret-%j.out
#SBATCH -e log/ret-%j.err

##- Needed resources
##SBATCH -p cpu
##SBATCH -t 0-2:00:00                # Run for a maximum time of 0 days, 12 hours, 00 mins, 00 secs
##SBATCH --nodes=1                    # Request N nodes
##SBATCH --ntasks-per-node=1          # Request N*M tasks
##SBATCH --cpus-per-task=32           # Request N*M*K cores
##SBATCH --qos=cpu-debug            # Request QOS Type

#SBATCH -p r8nv-gpu-hw
#SBATCH -t 0-24:00:00
#SBATCH --nodes=1
#SBATCH --gres=gpu:8
#SBATCH --gres-flags=enforce-binding
#SBATCH --constraint="Ada"
#SBATCH --qos=gpu-normal

#- Operstions
echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"
#- CPU and Mem
lscpu

#- Load environments
[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"

#- tools
module load slurm-tools/v1.0
module load gcc/9.3.0 
module load cmake/3.21.7
module load cluster-tools/v1.0
module load git/2.31.1
module list                       # list modules loaded by default
##- virtualenv

[[ -z "${ECHO_CONDA_SH:-}" ]] || source "${ECHO_CONDA_SH}"
conda activate rl

#- Job step
cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}"
source env.sh
cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}/scripts/datasets/exebench_data"
echo "HOST=$(hostname)"
ulimit -u
cat /sys/fs/cgroup/pids.max 2>/dev/null || true
cat /sys/fs/cgroup/pids.current 2>/dev/null || true
cat /proc/self/limits | grep -E 'Max processes|Max open files'
python process_exebench.py -n $1 -c $2 -id $3

#- End
echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"
