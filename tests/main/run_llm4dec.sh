export NEED_HEADER=TRUE

model="llm4dec-6.7b-v1.5"
model="llm4dec-6.7b-v2"

benchmarks=(
    human_eval
    exebench_real
    synthesis
)

for benchmark in "${benchmarks[@]}"; do
    python3 decompile_llm4dec.py -n "$model" -b "$benchmark"
    (
        cd "../../benchmarks/$benchmark" || exit 1
        python eval.py
    )
done

unset NEED_HEADER