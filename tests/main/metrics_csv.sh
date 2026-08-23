#!/usr/bin/env bash

# CSV output helper for benchmark runners.  Each runner sets its own default;
# callers may still override METRICS_CSV explicitly.
METRICS_CSV="${METRICS_CSV:-${SCRIPT_DIR}/csv/metrics.csv}"

csv_quote() {
    local value="${1//\"/\"\"}"
    printf '"%s"' "${value}"
}

append_metrics_csv() {
    local benchmark="$1"
    local method="$2"
    local config="$3"
    local match_rate="$4"
    local correctness_rate="$5"
    local edit_dist="$6"
    local csv_dir
    csv_dir="$(dirname -- "${METRICS_CSV}")"
    mkdir -p "${csv_dir}"

    (
        flock -x 9
        if [[ ! -s "${METRICS_CSV}" ]]; then
            printf '%s\n' 'benchmark,method,config,mr,cr,dist' >&9
        fi
        csv_quote "${benchmark}" >&9
        printf ',' >&9
        csv_quote "${method}" >&9
        printf ',' >&9
        csv_quote "${config}" >&9
        printf ',%s,%s,%s\n' "${match_rate}" "${correctness_rate}" "${edit_dist}" >&9
    ) 9>> "${METRICS_CSV}"
}
