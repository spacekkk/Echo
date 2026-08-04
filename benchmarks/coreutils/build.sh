#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
COREUTILS_VERSION="${COREUTILS_VERSION:-9.11}"
COREUTILS_SHA256="${COREUTILS_SHA256:-394024eda0a5955217ceda9cd1201e65dc8fa3aa29c2951135a49521d57c3cc3}"
COREUTILS_URL="${COREUTILS_URL:-https://ftp.gnu.org/gnu/coreutils/coreutils-${COREUTILS_VERSION}.tar.xz}"
TARBALL="${SCRIPT_DIR}/.source/coreutils-${COREUTILS_VERSION}.tar.xz"
SOURCE_DIR="${SCRIPT_DIR}/.source/coreutils-${COREUTILS_VERSION}"
BUILD_DIR="${SCRIPT_DIR}/.build/coreutils-${COREUTILS_VERSION}"
BINARY_DIR="${SCRIPT_DIR}/.binary"
JOBS="${JOBS:-$(nproc)}"

command -v curl >/dev/null
command -v gcc-12 >/dev/null
command -v make >/dev/null
command -v sha256sum >/dev/null
command -v strip >/dev/null
command -v tar >/dev/null

mkdir -p "${SCRIPT_DIR}/.source"
if [[ ! -f "${TARBALL}" ]]; then
  curl -fL "${COREUTILS_URL}" -o "${TARBALL}"
fi
printf '%s  %s\n' "${COREUTILS_SHA256}" "${TARBALL}" | sha256sum --check

if [[ ! -d "${SOURCE_DIR}" ]]; then
  tar -C "${SCRIPT_DIR}/.source" -xf "${TARBALL}"
fi

rm -rf -- "${BUILD_DIR}" "${BINARY_DIR}"
mkdir -p "${BUILD_DIR}" "${BINARY_DIR}"

(
  cd "${BUILD_DIR}"
  CC=gcc-12 CFLAGS="-O2" "${SOURCE_DIR}/configure"
  make -j"${JOBS}"
)

copied=0
while IFS= read -r -d '' candidate; do
  if file -b "${candidate}" | grep -q '^ELF .* executable'; then
    cp -- "${candidate}" "${BINARY_DIR}/$(basename -- "${candidate}")"
    copied=$((copied + 1))
  fi
done < <(find "${BUILD_DIR}/src" -maxdepth 1 -type f -perm -0100 -print0)

if [[ "${copied}" -eq 0 ]]; then
  echo "No coreutils ELF executables found under ${BUILD_DIR}/src" >&2
  exit 1
fi

find "${BINARY_DIR}" -maxdepth 1 -type f -exec strip --strip-all -- {} +

{
  printf 'coreutils_version\t%s\n' "${COREUTILS_VERSION}"
  printf 'source_url\t%s\n' "${COREUTILS_URL}"
  printf 'source_sha256\t%s\n' "${COREUTILS_SHA256}"
  printf 'compiler\t'
  gcc-12 --version | sed -n '1p'
  printf 'cflags\t-O2\n'
  printf 'strip_flags\t--strip-all\n'
  printf 'binary_count\t%s\n' "${copied}"
} > "${SCRIPT_DIR}/build-info.tsv"

echo "Built and stripped ${copied} coreutils executables."
echo "Binaries: ${BINARY_DIR}"
echo "Metadata: ${SCRIPT_DIR}/build-info.tsv"
