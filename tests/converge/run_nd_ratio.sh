benchmark="human_eval"

init_rounds=(
    20
    30
    40
    100
)

for init_round in "${init_rounds[@]}"; do
    repair_round=$((100 - init_round))

    python3 ../../scripts/decompile/decompile_pdec.py \
        -b "$benchmark" \
        --init-rounds "$init_round" \
        --repair-rounds "$repair_round"
done