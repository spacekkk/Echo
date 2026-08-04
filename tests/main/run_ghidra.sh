benchmarks=(
    human_eval
    synthesis
    exebench
)

for benchmark in "${benchmarks[@]}"; do
    python3 decompile_ghidra.py -b "$benchmark"
    (
        cd "../../benchmarks/$benchmark" || exit 1
        python eval.py
    )
done