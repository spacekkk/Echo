#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MAIN_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
REPO_ROOT="$(cd -- "${MAIN_DIR}/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python}"
DEVICE="${DEVICE:-cuda}"
BEAM="${BEAM:-5}"
FORKLIFT_BATCH_SIZE="${FORKLIFT_BATCH_SIZE:-16}"

# Load the repository-wide compiler and Python settings.  env.sh predates
# nounset mode and may reference an unset PYTHONPATH, so disable it only while
# sourcing the file.
set +u
source "${REPO_ROOT}/env.sh"
set -u
METRICS_CSV="${METRICS_CSV:-${MAIN_DIR}/csv/metrics_slade_forklift.csv}"
source "${MAIN_DIR}/metrics_csv.sh"

RUN_LOG_DIR="$(mktemp -d "${TMPDIR:-/tmp}/echo-baselines.XXXXXX")"
SUMMARY_FILE="${RUN_LOG_DIR}/summary.tsv"
trap 'find "${RUN_LOG_DIR}" -depth -delete' EXIT

printf 'benchmark\tmethod\tconfig\tmr\tcr\tdist\n' > "${SUMMARY_FILE}"

benchmarks=(
    exebench
    synthesis
    human_eval
)

cd "${REPO_ROOT}"

run_and_record() {
    local benchmark="$1"
    local model="$2"
    local compiler="$3"
    local optimization="$4"
    shift 4

    local eval_compiler="${compiler}"
    if [[ "${eval_compiler}" == clang ]]; then
        eval_compiler="clang-14"
    fi

    local log_file="${RUN_LOG_DIR}/${benchmark}-${model}-${optimization}.log"
    (
        export DEFAULT_CC="${eval_compiler}"
        export DEFAULT_CC_FLAG="-${optimization}"

        echo "[$(date '+%F %T')] Regenerating ${benchmark} binaries with ${DEFAULT_CC} ${DEFAULT_CC_FLAG}"
        cd "${REPO_ROOT}/benchmarks/${benchmark}"
        "${PYTHON_BIN}" gen_binary.py

        cd "${REPO_ROOT}"
        "$@"
    ) 2>&1 | tee "${log_file}"

    local match_rate correctness_rate edit_dist config
    match_rate="$(awk '/match ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
    correctness_rate="$(awk '/exe ratio[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"
    edit_dist="$(awk '/avg dist[[:space:]]*:/ { value=$NF } END { print value }' "${log_file}")"

    if [[ -z "${match_rate}" || -z "${correctness_rate}" || -z "${edit_dist}" ]]; then
        echo "ERROR: eval metrics were not found in ${model}/${benchmark}/${optimization}" >&2
        return 1
    fi

    config="${eval_compiler} -${optimization}"
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
        "${benchmark}" "${model}" "${config}" \
        "${match_rate}" "${correctness_rate}" "${edit_dist}" >> "${SUMMARY_FILE}"
    append_metrics_csv "${benchmark}" "${model}" "${config}" \
        "${match_rate}" "${correctness_rate}" "${edit_dist}"
}

for benchmark in "${benchmarks[@]}"; do
    echo "[$(date '+%F %T')] Forklift: ${benchmark}, clang -O3"
    run_and_record "${benchmark}" forklift clang O3 \
        "${PYTHON_BIN}" scripts/decompile/decompile_forklift.py \
        --benchmarks "${benchmark}" \
            --compiler clang \
            --device "${DEVICE}" \
            --beam "${BEAM}" \
            --batch-size "${FORKLIFT_BATCH_SIZE}"
done

for benchmark in "${benchmarks[@]}"; do
    for opt_level in O1 O2 O3; do
        echo "[$(date '+%F %T')] SLaDE: ${benchmark}, gcc-12 -${opt_level}"
        run_and_record "${benchmark}" slade gcc-12 "${opt_level}" \
            "${PYTHON_BIN}" scripts/decompile/decompile_slade.py \
            --benchmarks "${benchmark}" \
            --compiler gcc \
            --opt-level "${opt_level}" \
            --device "${DEVICE}" \
            --beam "${BEAM}"
    done
done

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
