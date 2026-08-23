#!/bin/bash
#SBATCH -J iris-cpu
#SBATCH -o log/ret-%j.out
#SBATCH -e log/ret-%j.err

#- Needed resources
#SBATCH -p r8cpu
#SBATCH -t 0-24:00:00                # Run for a maximum time of 0 days, 12 hours, 00 mins, 00 secs
#SBATCH --nodes=1                    # Request N nodes
#SBATCH --ntasks-per-node=1          # Request N*M tasks
#SBATCH --cpus-per-task=32           # Request N*M*K cores
#SBATCH --qos=cpu-normal            # Request QOS Type

#- Operstions
echo "Job start at $(date "+%Y-%m-%d %H:%M:%S")"
echo "Job run at:"
echo "$(hostnamectl)"
#- CPU and Mem
lscpu

ldd --version

#- Load environments
[[ -z "${ECHO_MODULE_ENV:-}" ]] || source "${ECHO_MODULE_ENV}"

#- tools
module list                       # list modules loaded by default
##- virtualenv

[[ -z "${ECHO_CONDA_SH:-}" ]] || source "${ECHO_CONDA_SH}"
conda activate rl

#- Log information

#- Job step
cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}"
source env.sh
cd "${ECHO_REPO_ROOT:?Set ECHO_REPO_ROOT to the repository root}/scripts/datasets/exebench_data"
ulimit -u
python process_exebench.py -n $1 -c $2 -id $3

#- End
echo "Job end at $(date "+%Y-%m-%d %H:%M:%S")"
