rm log/*
rm datas -rf
mkdir datas
sbatch sample_code/sample_slurm.sh 4
sbatch sample_code/sample_slurm.sh 5
sbatch sample_code/sample_slurm.sh 6
sbatch sample_code/sample_slurm.sh 7
sbatch sample_code/sample_slurm.sh 8
