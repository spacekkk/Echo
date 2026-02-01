#!/bin/bash
rm log/*
N=6
C=64

for ((ID=0; ID<N; ID++)); do
    echo "Submitting node $ID ..."
    sbatch slurm.sh $N $C $ID
done
