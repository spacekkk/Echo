#!/usr/bin/env bash

# Run the Echo evaluation matrix and append results to csv/metrics_ours.csv.
#
# Basic usage:
#   ./run_echo.sh http://MODEL_SERVER:8000
#
# The server can also be supplied through the environment:
#   ECHO_MODEL_SERVER=http://MODEL_SERVER:8000 ./run_echo.sh
#
# Select benchmarks, compiler configurations, and refinement rounds:
#   BENCHMARKS="human_eval synthesis exebench" \
#   CONFIGS="gcc-12|-O3 clang-14|-O3" \
#   PHASE_1_ROUNDS=10 PHASE_2_ROUNDS=10 PHASE_3_ROUNDS=0 \
#   ./run_echo.sh http://MODEL_SERVER:8000
#
# Optional variables: TOPK, JOBS, START_AFTER, PYTHON_BIN, METRICS_CSV, and
# ECHO_REQUEST_TIMEOUT (HTTP timeout in seconds, default: 600).

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
export PYTHONUNBUFFERED=1
METHOD="${METHOD:-echo}"

PHASE_1_ROUNDS="${PHASE_1_ROUNDS:-10}"
PHASE_2_ROUNDS="${PHASE_2_ROUNDS:-10}"
PHASE_3_ROUNDS="${PHASE_3_ROUNDS:-0}"
TOPK="${TOPK:-5}"
JOBS="${JOBS:-}"
START_AFTER="${START_AFTER:-}"
SERVER="${1:-${ECHO_MODEL_SERVER:-}}"

if [[ -z "${SERVER}" ]]; then
    echo "Usage: $0 http://MODEL_SERVER:PORT" >&2
    echo "Alternatively, set ECHO_MODEL_SERVER." >&2
    exit 2
fi
if [[ "${SERVER}" != http://* && "${SERVER}" != https://* ]]; then
    SERVER="http://${SERVER}"
fi

set +u
source "${REPO_ROOT}/env.sh"
set -u
METRICS_CSV="${METRICS_CSV:-${SCRIPT_DIR}/csv/metrics_ours.csv}"
source "${SCRIPT_DIR}/metrics_csv.sh"

read -r -a benchmarks <<< "${BENCHMARKS:-human_eval exebench synthesis}"
#read -r -a configs <<< "${CONFIGS:-clang-14|-O3 gcc-12|-O1 gcc-12|-O2 gcc-12|-O3}"
# Only test for gcc-12 -O3
read -r -a configs <<< "${CONFIGS:-gcc-12|-O3}"

RUN_LOG_DIR="$(mktemp -d "${TMPDIR:-/tmp}/echo-run.XXXXXX")"
SUMMARY_FILE="${RUN_LOG_DIR}/summary.tsv"
trap 'find "${RUN_LOG_DIR}" -depth -delete' EXIT
printf 'benchmark\tmethod\tconfig\tmr\tcr\tdist\n' > "${SUMMARY_FILE}"

cd "${SCRIPT_DIR}"

resume_reached=false
if [[ -z "${START_AFTER}" ]]; then
    resume_reached=true
fi

for config_spec in "${configs[@]}"; do
    IFS='|' read -r config_cc config_flags <<< "${config_spec}"
    export DEFAULT_CC="${config_cc}"
    export DEFAULT_CC_FLAG="${config_flags}"

    for benchmark in "${benchmarks[@]}"; do
        run_key="${benchmark}|${config_cc}|${config_flags}"
        if [[ "${resume_reached}" == false ]]; then
            echo "Reusing completed run: ${run_key}"
            if [[ "${run_key}" == "${START_AFTER}" ]]; then
                resume_reached=true
            fi
            continue
        fi

        benchmark_dir="${REPO_ROOT}/benchmarks/${benchmark}"
        log_file="${RUN_LOG_DIR}/${benchmark}-${config_cc}-${config_flags#-}.log"
        decompile_dir="${benchmark_dir}/.decompile"

        echo_args=(
            "${REPO_ROOT}/scripts/decompile/decompile_echo.py"
            --bench "${benchmark}"
            --server "${SERVER}"
            --phase-1-rounds "${PHASE_1_ROUNDS}"
            --phase-2-rounds "${PHASE_2_ROUNDS}"
            --phase-3-rounds "${PHASE_3_ROUNDS}"
            --topk "${TOPK}"
        )
        if [[ -n "${JOBS}" ]]; then
            echo_args+=(--jobs "${JOBS}")
        fi

        (
            set -e
            echo "[$(date '+%F %T')] Regenerating ${benchmark} binaries with ${config_cc} ${config_flags}"
            cd "${benchmark_dir}"
            "${PYTHON_BIN}" gen_binary.py

            echo "[$(date '+%F %T')] Running Echo via ${SERVER} (unknown compiler configuration)"
            cd "${SCRIPT_DIR}"
            "${PYTHON_BIN}" "${echo_args[@]}"

            [[ -s "${decompile_dir}/.configs.json" ]] || {
                echo "ERROR: Echo did not export predictions to ${decompile_dir}" >&2
                exit 1
            }

            cd "${benchmark_dir}"
            "${PYTHON_BIN}" eval.py
        ) 2>&1 | tee "${log_file}"

        match_rate="$(awk '/match ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        correctness_rate="$(awk '/exe ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        edit_dist="$(awk '/avg dist[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
        [[ -n "${match_rate}" && -n "${correctness_rate}" && -n "${edit_dist}" ]] || {
            echo "ERROR: eval metrics not found for ${METHOD}/${benchmark}/${config_cc}/${config_flags}" >&2
            exit 1
        }

        config="${config_cc} ${config_flags}"
        printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
            "${benchmark}" "${METHOD}" "${config}" \
            "${match_rate}" "${correctness_rate}" "${edit_dist}" >> "${SUMMARY_FILE}"
        append_metrics_csv "${benchmark}" "${METHOD}" "${config}" \
            "${match_rate}" "${correctness_rate}" "${edit_dist}"
    done
done

if [[ "${resume_reached}" == false ]]; then
    echo "ERROR: START_AFTER did not match any run: ${START_AFTER}" >&2
    exit 1
fi

echo
echo 'Final evaluation summary'
printf '%-12s %-10s %-18s %-12s %-12s %-12s\n' \
    benchmark method config mr cr dist
while IFS=$'\t' read -r benchmark method config match_rate correctness_rate edit_dist; do
    [[ "${benchmark}" == benchmark ]] && continue
    printf '%-12s %-10s %-18s %-12s %-12s %-12s\n' \
        "${benchmark}" "${method}" "${config}" \
        "${match_rate}" "${correctness_rate}" "${edit_dist}"
done < "${SUMMARY_FILE}"
echo "CSV metrics: ${METRICS_CSV}"
