#!/bin/bash
rm log/*
N=6
C=112

for ((ID=0; ID<N; ID++)); do
    echo "Submitting node $ID ..."
    sbatch slurm.sh $N $C $ID
done
