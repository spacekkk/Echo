#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

unset HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy
export LLM4DEC_V15_SERVER="${LLM4DEC_V15_SERVER:-127.0.0.1}"
export LLM4DEC_V2_SERVER="${LLM4DEC_V2_SERVER:-127.0.0.1}"
export NO_PROXY="127.0.0.1,127.0.0.1,127.0.0.1,127.0.0.1${NO_PROXY:+,${NO_PROXY}}"
export no_proxy="${NO_PROXY}"
export METHODS="llm4dec-v1.5 llm4dec-v2 ghidra gpt-5.6 echo"
export BENCHMARKS="${BENCHMARKS:-human_eval synthesis exebench}"
export RUN_ID="${RUN_ID:-baselines-local-gcc12-o3}"
export KEEP_LOGS=0

exec "${SCRIPT_DIR}/run_gcc12_o3.sh"
