#!/bin/bash
rm log/*
rm datas/*
N=5

for ((ID=0; ID<N; ID++)); do
    echo "Submitting node $ID ..."
    sbatch sample_slurm.sh $ID $N
done
