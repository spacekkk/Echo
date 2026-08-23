#!/usr/bin/env bash
set -euo pipefail

: "${ECHO_MODEL_REPO:?Set ECHO_MODEL_REPO to the Hugging Face model repository}"
MODEL_DIR="${ECHO_MODEL_ROOT:-$(pwd)/echo-1.3b}"
hf download "${ECHO_MODEL_REPO}" --repo-type model --local-dir "${MODEL_DIR}"
