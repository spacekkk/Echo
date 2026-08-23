# Project path
export ECHO_REPO_ROOT="${ECHO_REPO_ROOT:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)}"

# Psychec for C program header synthesis
export ECHO_PSYCHEC_ROOT="${ECHO_PSYCHEC_ROOT:-${ECHO_REPO_ROOT}/thirdparty/psychec}"

# Path to our domain specific model
export ECHO_MODEL_ROOT="${ECHO_MODEL_ROOT:-${ECHO_REPO_ROOT}/models/echo-1.3b}"

# Libclang is used for normalization
export LIBCLANG_PATH="${LIBCLANG_PATH:-${ECHO_REPO_ROOT}/scripts/cc/clang/14/lib/libclang.so}"

# Ground truth compilation configuration for preparing the benchmarks
export DEFAULT_CC="gcc-12"
export DEFAULT_CC_FLAG="-O3"

# Optional site-specific setup files used by the Slurm helpers.
export ECHO_CONDA_SH="${ECHO_CONDA_SH:-}"
export ECHO_MODULE_ENV="${ECHO_MODULE_ENV:-}"
export PYTHONPATH="${ECHO_REPO_ROOT}/python${PYTHONPATH:+:${PYTHONPATH}}"
export PATH="${ECHO_PSYCHEC_ROOT}/build:${ECHO_PSYCHEC_ROOT}:${PATH}"

# Training dependancies
export ECHO_CACHE_ROOT="${ECHO_CACHE_ROOT:-${ECHO_REPO_ROOT}/.cache}"
