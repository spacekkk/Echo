#!/bin/bash
rm log/*
rm datas/*
N=5

for ((ID=0; ID<N; ID++)); do
    echo "Submitting node $ID ..."
    sbatch sample_slurm.sh $ID $N
done
#sbatch sample_slurm.sh 0 $N
#sbatch sample_slurm.sh 1 $N
#sbatch sample_slurm.sh 2 $N
