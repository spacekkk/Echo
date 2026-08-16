#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_URL="https://github.com/jgamblin/Mirai-Source-Code.git"
SOURCE_COMMIT="4889a6f797237f1d4210839bcefd9f89c57c0770"
SOURCE_DIR="${SCRIPT_DIR}/.source/Mirai-Source-Code"
BUILD_DIR="${SCRIPT_DIR}/.build"
BINARY_DIR="${SCRIPT_DIR}/.binary"
DEFAULT_GCC="${SCRIPT_DIR}/../../scripts/cc/gcc/9/bin/gcc"
CC_BIN="${1:-${MIRAI_CC:-${DEFAULT_GCC}}}"
STRIP_BIN="${MIRAI_STRIP:-strip}"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [gcc-binary]" >&2
  exit 2
fi

for tool in git "${CC_BIN}" "${STRIP_BIN}" file chmod; do
  if ! command -v "${tool}" >/dev/null; then
    echo "Required tool not found: ${tool}" >&2
    exit 1
  fi
done
compiler_path="$(command -v "${CC_BIN}")"
strip_path="$(command -v "${STRIP_BIN}")"

echo "[1/5] Compiler: ${compiler_path}"
echo "[1/5] Strip tool: ${strip_path}"

mkdir -p "${SCRIPT_DIR}/.source"
if [[ ! -d "${SOURCE_DIR}/.git" ]]; then
  echo "[2/5] Cloning Mirai source at fixed commit ..."
  git clone "${SOURCE_URL}" "${SOURCE_DIR}"
fi
if ! git -C "${SOURCE_DIR}" cat-file -e "${SOURCE_COMMIT}^{commit}" 2>/dev/null; then
  echo "[2/5] Fetching fixed source commit ..."
  git -C "${SOURCE_DIR}" fetch origin "${SOURCE_COMMIT}"
fi
echo "[2/5] Checking out source commit ${SOURCE_COMMIT} ..."
git -C "${SOURCE_DIR}" checkout --detach "${SOURCE_COMMIT}"
actual_commit="$(git -C "${SOURCE_DIR}" rev-parse HEAD)"
if [[ "${actual_commit}" != "${SOURCE_COMMIT}" ]]; then
  echo "Unexpected source commit: ${actual_commit}" >&2
  exit 1
fi

rm -rf -- "${BUILD_DIR}" "${BINARY_DIR}"
mkdir -p "${BUILD_DIR}" "${BINARY_DIR}"

# This follows Mirai's upstream x86 release flags. DEBUG changes the historical
# sample's C2 address to loopback; it does not make the sample safe to execute.
output="${BUILD_DIR}/mirai-x86_64-O3"
echo "[3/5] Compiling one Mirai x86-64 binary with GCC -O3 ..."
"${CC_BIN}" -std=c99 "${SOURCE_DIR}"/mirai/bot/*.c \
  -I"${SOURCE_DIR}/mirai/bot" \
  -DDEBUG -DMIRAI_TELNET \
  -O3 -fcommon -fomit-frame-pointer -fdata-sections -ffunction-sections \
  -Wl,--gc-sections -o "${output}"
echo "[4/5] Stripping symbols and disabling execution ..."
"${STRIP_BIN}" --strip-all -- "${output}"
cp -- "${output}" "${BINARY_DIR}/$(basename -- "${output}")"

for binary in "${BINARY_DIR}"/*; do
  file "${binary}" | grep -q 'ELF 64-bit'
done
chmod 0644 "${BINARY_DIR}"/*
echo "[5/5] Verified stripped x86-64 ELF output."

gcc_version="$("${CC_BIN}" -dumpfullversion -dumpversion)"
gcc_target="$("${CC_BIN}" -dumpmachine)"
{
  printf 'family\tMirai\n'
  printf 'source_url\t%s\n' "${SOURCE_URL}"
  printf 'source_commit\t%s\n' "${SOURCE_COMMIT}"
  printf 'compiler_path\t%s\n' "${compiler_path}"
  printf 'compiler_version\t%s\n' "${gcc_version}"
  printf 'compiler_target\t%s\n' "${gcc_target}"
  printf 'strip_path\t%s\n' "${strip_path}"
  printf 'architectures\tx86-64\n'
  printf 'optimization_level\tO3\n'
  printf 'preprocessor_flags\t-DDEBUG -DMIRAI_TELNET\n'
  printf 'linkage\tdynamic (static libc unavailable; excludes libc internals from the benchmark)\n'
  printf 'compile_flags\t-fcommon -fomit-frame-pointer -fdata-sections -ffunction-sections -Wl,--gc-sections\n'
  printf 'strip_flags\t--strip-all\n'
  printf 'binary_mode\t0644 (intentionally non-executable)\n'
  printf 'execution_policy\tstatic analysis only; never execute samples\n'
  printf 'binary_count\t1\n'
} > "${SCRIPT_DIR}/build-info.tsv"

echo "Prepared 1 stripped, non-executable Mirai x86-64 binary."
