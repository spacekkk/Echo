#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"

OPENSSL_REPOSITORY="${OPENSSL_REPOSITORY:-https://github.com/openssl/openssl.git}"
OPENSSL_TAG="${OPENSSL_TAG:-openssl-3.5.7}"
SOURCE_DIR="${SCRIPT_DIR}/.source/openssl"
BUILD_DIR="${SCRIPT_DIR}/.build/${OPENSSL_TAG}"
BINARY_DIR="${SCRIPT_DIR}/.binary"
JOBS="${JOBS:-$(nproc)}"

command -v git >/dev/null
command -v gcc-12 >/dev/null
command -v make >/dev/null
command -v strip >/dev/null

if [[ ! -d "${SOURCE_DIR}/.git" ]]; then
  mkdir -p "$(dirname -- "${SOURCE_DIR}")"
  git clone \
    --depth 1 \
    --branch "${OPENSSL_TAG}" \
    "${OPENSSL_REPOSITORY}" \
    "${SOURCE_DIR}"
else
  current_tag="$(git -C "${SOURCE_DIR}" describe --tags --exact-match 2>/dev/null || true)"
  if [[ "${current_tag}" != "${OPENSSL_TAG}" ]]; then
    echo "Existing source is ${current_tag:-not at a tag}; expected ${OPENSSL_TAG}." >&2
    echo "Remove ${SOURCE_DIR} or set OPENSSL_TAG to the checked-out tag." >&2
    exit 1
  fi
fi

rm -rf -- "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}" "${BINARY_DIR}"

(
  cd "${BUILD_DIR}"
  CC=gcc-12 "${SOURCE_DIR}/Configure" \
    linux-x86_64 \
    shared \
    no-tests \
    no-docs \
    -O3
  make -j"${JOBS}" build_sw
)

cp -L -- "${BUILD_DIR}/libssl.so.3" "${BINARY_DIR}/libssl.so.3"
strip --strip-all "${BINARY_DIR}/libssl.so.3"

echo "Built and stripped:"
file "${BINARY_DIR}/libssl.so.3"
readelf -h "${BINARY_DIR}/libssl.so.3" | sed -n \
  -e '/Class:/p' \
  -e '/Type:/p' \
  -e '/Machine:/p'

PYTHONPATH="${REPO_ROOT}/python" \
  "${PYTHON:-python3}" \
  "${SCRIPT_DIR}/prepare_functions.py"

