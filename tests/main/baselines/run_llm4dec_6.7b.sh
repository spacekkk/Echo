#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MAIN_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
REPO_ROOT="$(cd -- "${MAIN_DIR}/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
REPEAT="${REPEAT:-1}"
ROUNDS="${ROUNDS:-1}"
LLM4DEC_V15_SERVER="${LLM4DEC_V15_SERVER:-127.0.0.1}"
LLM4DEC_V2_SERVER="${LLM4DEC_V2_SERVER:-127.0.0.1}"

set +u
source "${REPO_ROOT}/env.sh"
set -u
METRICS_CSV="${METRICS_CSV:-${MAIN_DIR}/csv/metrics_llm4dec_6.7b.csv}"
source "${MAIN_DIR}/metrics_csv.sh"

# The inference servers are on the internal network.  Do not route their
# requests through the login-node proxy (equivalent to running proxy_off).
unset HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy
export NO_PROXY="127.0.0.1,127.0.0.1${NO_PROXY:+,${NO_PROXY}}"
export no_proxy="${NO_PROXY}"

read -r -a benchmarks <<< "${BENCHMARKS:-human_eval exebench synthesis}"
read -r -a models <<< "${MODELS:-llm4dec-6.7b-v1.5 llm4dec-6.7b-v2}"
configs=(
    'gcc-12|-O1'
    'gcc-12|-O2'
    'gcc-12|-O3'
    'clang-14|-O3'
)

export NEED_HEADER=TRUE
RUN_LOG_DIR="$(mktemp -d "${TMPDIR:-/tmp}/echo-llm4dec.XXXXXX")"
SUMMARY_FILE="${RUN_LOG_DIR}/summary.tsv"
trap 'unset NEED_HEADER; find "${RUN_LOG_DIR}" -depth -delete' EXIT

printf 'benchmark\tmethod\tconfig\tmr\tcr\tdist\n' \
    > "${SUMMARY_FILE}"

cd "${MAIN_DIR}"

server_for_model() {
    case "$1" in
        llm4dec-6.7b-v1.5) printf '%s\n' "${LLM4DEC_V15_SERVER}" ;;
        llm4dec-6.7b-v2) printf '%s\n' "${LLM4DEC_V2_SERVER}" ;;
        *) echo "ERROR: no server configured for $1" >&2; return 2 ;;
    esac
}

for model in "${models[@]}"; do
    server="$(server_for_model "${model}")"
    for config_spec in "${configs[@]}"; do
        IFS='|' read -r config_cc config_flags <<< "${config_spec}"
        export DEFAULT_CC="${config_cc}"
        export DEFAULT_CC_FLAG="${config_flags}"

        for benchmark in "${benchmarks[@]}"; do
            benchmark_dir="${REPO_ROOT}/benchmarks/${benchmark}"
            if [[ ! -f "${benchmark_dir}/eval.py" ]]; then
                echo "ERROR: benchmark not found: ${benchmark_dir}" >&2
                exit 2
            fi

            config_label="${config_cc}_${config_flags#-}"
            log_file="${RUN_LOG_DIR}/${benchmark}-${model}-${config_label}.log"
            echo "[$(date '+%F %T')] Running ${model} on ${benchmark}, ${config_cc} ${config_flags}, via ${server}"
            {
                echo "[$(date '+%F %T')] Regenerating ${benchmark} binaries with ${config_cc} ${config_flags}"
                cd "${benchmark_dir}"
                "${PYTHON_BIN}" gen_binary.py
                cd "${SCRIPT_DIR}"

                "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_llm4dec.py" \
                    --name "${model}" \
                    --server "${server}" \
                    --bench "${benchmark}" \
                    --repeat "${REPEAT}" \
                    --round "${ROUNDS}"

                echo "[$(date '+%F %T')] Evaluating ${model} on ${benchmark}, ${config_cc} ${config_flags}"
                cd "${benchmark_dir}"
                "${PYTHON_BIN}" eval.py
                cd "${SCRIPT_DIR}"
            } 2>&1 | tee "${log_file}"

            match_rate="$(awk '/match ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
            correctness_rate="$(awk '/exe ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
            edit_dist="$(awk '/avg dist[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
            if [[ -z "${match_rate}" || -z "${correctness_rate}" || -z "${edit_dist}" ]]; then
                echo "ERROR: eval metrics not found for ${model}/${benchmark}/${config_label}" >&2
                exit 1
            fi
            config="${config_cc} ${config_flags}"
            printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
                "${benchmark}" "${model}" "${config}" \
                "${match_rate}" "${correctness_rate}" "${edit_dist}" >> "${SUMMARY_FILE}"
            append_metrics_csv "${benchmark}" "${model}" "${config}" \
                "${match_rate}" "${correctness_rate}" "${edit_dist}"
        done
    done
done

echo
echo 'Final evaluation summary'
printf '%-12s %-22s %-18s %-12s %-12s %-12s\n' \
    benchmark method config mr cr dist
while IFS=$'\t' read -r benchmark method config match_rate correctness_rate edit_dist; do
    [[ "${benchmark}" == benchmark ]] && continue
    printf '%-12s %-22s %-18s %-12s %-12s %-12s\n' \
        "${benchmark}" "${method}" "${config}" \
        "${match_rate}" "${correctness_rate}" "${edit_dist}"
done < "${SUMMARY_FILE}"
echo "CSV metrics: ${METRICS_CSV}"
