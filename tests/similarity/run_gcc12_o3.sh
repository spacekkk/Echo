#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
OUT_ROOT="${OUT_ROOT:-${SCRIPT_DIR}/results}"
DEVICE="${DEVICE:-cuda}"
BEAM="${BEAM:-5}"
KEEP_LOGS="${KEEP_LOGS:-0}"
read -r -a BENCH_ARRAY <<< "${BENCHMARKS:-human_eval synthesis exebench}"
#read -r -a METHOD_ARRAY <<< "${METHODS:-slade llm4dec-v1.5 llm4dec-v2 ghidra gpt-5.6 pdec}"
read -r -a METHOD_ARRAY <<< "${METHODS:-ghidra gpt-5.6 pdec}"

set +u
source "${REPO_ROOT}/env.sh"
set -u
export DEFAULT_CC=gcc-12 DEFAULT_CC_FLAG=-O3 NEED_HEADER=TRUE

# proxy_on is an interactive-shell alias on the cluster, so define its
# equivalent for this non-interactive script.
proxy_on() {
    export http_proxy=http://127.0.0.1:8012
    export https_proxy=http://127.0.0.1:8012
    export HTTP_PROXY=http://127.0.0.1:8012
    export HTTPS_PROXY=http://127.0.0.1:8012
    export all_proxy=socks5h://127.0.0.1:8012
    export ALL_PROXY=socks5h://127.0.0.1:8012
    echo "Proxy ON: 127.0.0.1:8012"
}

archive_output() {
    local method="$1" benchmark="$2" generated="$3" record_marker="$4"
    local archive="${OUT_ROOT}/${method}/${benchmark}/.decompile"
    mkdir -p "$(dirname -- "${archive}")"
    if [[ ! -d "${generated}" ]]; then
        echo "ERROR: missing output directory: ${generated}" >&2; return 1
    fi
    cp -a "${generated}" "${archive}"
    local record_archive="${OUT_ROOT}/${method}/${benchmark}/records"
    mkdir -p "${record_archive}"
    if [[ -d "${SCRIPT_DIR}/records" ]]; then
        find "${SCRIPT_DIR}/records" -maxdepth 1 -type f \
            -name "*${benchmark}*" -newer "${record_marker}" \
            -exec cp -a -t "${record_archive}" -- {} +
    fi
}

run_one() {
    local method="$1" benchmark="$2"
    local bench_dir="${REPO_ROOT}/benchmarks/${benchmark}"
    local record_marker
    record_marker="$(mktemp "${TMPDIR:-/tmp}/pdec-record-marker.XXXXXX")"
    echo "[$(date '+%F %T')] ${method}: ${benchmark}, gcc-12 -O3"
    ( cd "${bench_dir}"; "${PYTHON_BIN}" gen_binary.py )
    case "${method}" in
        slade)
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_slade.py" \
                --benchmarks "${benchmark}" --compiler gcc --opt-level O3 \
                --device "${DEVICE}" --beam "${BEAM}" --no-eval
            generated="${bench_dir}/.decompile_slade" ;;
        llm4dec-v1.5|llm4dec-v2)
            model="llm4dec-6.7b-${method#llm4dec-}"
            server_var="LLM4DEC_V15_SERVER"; [[ "${method}" == llm4dec-v2 ]] && server_var="LLM4DEC_V2_SERVER"
            server="${!server_var:?set ${server_var} for ${method}}"
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_llm4dec.py" \
                --name "${model}" --server "${server}" --bench "${benchmark}" --repeat 1 --round 1
            generated="${bench_dir}/.decompile" ;;
        ghidra)
            proxy_on
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_ghidra.py" --bench "${benchmark}" --name "${GHIDRA_MODEL:-gpt-5.6-luna}"
            generated="${bench_dir}/.decompile" ;;
        gpt-5.6)
            proxy_on
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_llm.py" --model "${MODEL:-gpt-5.6-luna}" --bench "${benchmark}"
            generated="${bench_dir}/.decompile" ;;
        pdec)
            "${PYTHON_BIN}" "${REPO_ROOT}/scripts/decompile/decompile_pdec.py" --bench "${benchmark}" \
                --phase-1-rounds "${PHASE_1_ROUNDS:-10}" --phase-2-rounds "${PHASE_2_ROUNDS:-10}" \
                --phase-3-rounds "${PHASE_3_ROUNDS:-0}" --topk "${TOPK:-5}"
            generated="${bench_dir}/.decompile" ;;
        *) echo "ERROR: unknown method: ${method}" >&2; return 2 ;;
    esac
    archive_output "${method}" "${benchmark}" "${generated}" "${record_marker}"
    rm -f -- "${record_marker}"
} 

for method in "${METHOD_ARRAY[@]}"; do
    for benchmark in "${BENCH_ARRAY[@]}"; do
        if [[ "${KEEP_LOGS}" == 0 ]]; then
            run_one "${method}" "${benchmark}"
        else
            mkdir -p "${OUT_ROOT}/${method}/${benchmark}"
            run_one "${method}" "${benchmark}" 2>&1 | tee "${OUT_ROOT}/${method}/${benchmark}/run.log"
        fi
    done
done
