#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MAIN_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
REPO_ROOT="$(cd -- "${MAIN_DIR}/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python}"
MODEL="${MODEL:-gpt-5.6-luna}"

set +u
source "${REPO_ROOT}/env.sh"
set -u
METRICS_CSV="${METRICS_CSV:-${MAIN_DIR}/csv/metrics_gpt-5.6-luna.csv}"
source "${MAIN_DIR}/metrics_csv.sh"

read -r -a benchmarks <<< "${BENCHMARKS:-human_eval exebench synthesis}"
configs=('gcc-12|-O1' 'gcc-12|-O2' 'gcc-12|-O3' 'clang-14|-O3')

RUN_LOG_DIR="$(mktemp -d "${TMPDIR:-/tmp}/echo-gpt-luna.XXXXXX")"
SUMMARY_FILE="${RUN_LOG_DIR}/summary.tsv"
trap 'find "${RUN_LOG_DIR}" -depth -delete' EXIT
printf 'benchmark\tmethod\tconfig\tmr\tcr\tdist\n' > "${SUMMARY_FILE}"

for config_spec in "${configs[@]}"; do
    IFS='|' read -r config_cc config_flags <<< "${config_spec}"
    export DEFAULT_CC="${config_cc}"
    export DEFAULT_CC_FLAG="${config_flags}"
    for benchmark in "${benchmarks[@]}"; do
        benchmark_dir="${REPO_ROOT}/benchmarks/${benchmark}"
        log_file="${RUN_LOG_DIR}/${benchmark}-${config_cc}-${config_flags#-}.log"
        {
            echo "[$(date '+%F %T')] Regenerating ${benchmark} binaries with ${config_cc} ${config_flags}"
            cd "${benchmark_dir}"
            "${PYTHON_BIN}" gen_binary.py
            cd "${MAIN_DIR}"
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_llm.py" \
                --model "${MODEL}" --bench "${benchmark}"
            cd "${benchmark_dir}"
            "${PYTHON_BIN}" eval.py
        } 2>&1 | tee "${log_file}"

        match_rate="$(awk '/match ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        correctness_rate="$(awk '/exe ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        edit_dist="$(awk '/avg dist[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        [[ -n "${match_rate}" && -n "${correctness_rate}" && -n "${edit_dist}" ]] || {
            echo "ERROR: eval metrics not found for ${MODEL}/${benchmark}/${config_cc}/${config_flags}" >&2
            exit 1
        }
        config="${config_cc} ${config_flags}"
        printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
            "${benchmark}" "${MODEL}" "${config}" \
            "${match_rate}" "${correctness_rate}" "${edit_dist}" >> "${SUMMARY_FILE}"
        append_metrics_csv "${benchmark}" "${MODEL}" "${config}" \
            "${match_rate}" "${correctness_rate}" "${edit_dist}"
    done
done

echo
echo 'Final evaluation summary'
column -t -s $'\t' "${SUMMARY_FILE}"
echo "CSV metrics: ${METRICS_CSV}"
