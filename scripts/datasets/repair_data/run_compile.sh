rm log/*
rm compiled -rf
mkdir compiled

sbatch compile_slurm_cpu.sh datas_v1 0
sbatch compile_slurm_cpu.sh datas_v1 1
sbatch compile_slurm_cpu.sh datas_v1 3
sbatch compile_slurm_cpu.sh datas_v2 0
sbatch compile_slurm_cpu.sh datas_v2 2
sbatch compile_slurm_cpu.sh datas_v2 3
sbatch compile_slurm_cpu.sh datas_v2 4
sbatch compile_slurm.sh datas_v3 0
sbatch compile_slurm.sh datas_v3 2
sbatch compile_slurm.sh datas_v3 4
