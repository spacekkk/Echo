model="gpt-5.6-luna"

benchmarks=(
    human_eval
    exebench_real
    synthesis
)

for benchmark in "${benchmarks[@]}"; do
    python ../../scripts/decompile/decompile_llm.py -n "$model" -b "$benchmark"
    (
        cd "../../benchmarks/$benchmark" || exit 1
        python eval.py
    )
done