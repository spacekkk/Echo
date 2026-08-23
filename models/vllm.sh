#!/usr/bin/env bash
set -euo pipefail

export UVICORN_ACCESS_LOG=false
export LOGLEVEL=WARNING
model="${1:?model path is required}"
n_gpus="${2:?GPU count is required}"
max_model_len="${3:?maximum model length is required}"
served_model="${ECHO_SERVED_MODEL_NAME:-echo-1.3b}"

exec vllm serve "${model}" \
    --port "${ECHO_MODEL_PORT:-8000}" \
    --served-model-name "${served_model}" \
    --max-model-len "${max_model_len}" \
    --gpu-memory-utilization "${ECHO_GPU_MEMORY_UTILIZATION:-0.9}" \
    --tensor-parallel-size "${n_gpus}"

