#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${PSYCHEC_SOURCE_DIR:-${SCRIPT_DIR}/psychec}"
REVISION="7930108c08c8ac1b81cf4e2a980edbe708517462"

command -v git >/dev/null || { echo "git is required" >&2; exit 1; }
command -v cmake >/dev/null || { echo "cmake is required" >&2; exit 1; }
command -v stack >/dev/null || { echo "Haskell Stack is required" >&2; exit 1; }

if [[ ! -d "${SOURCE_DIR}/.git" ]]; then
    git clone https://github.com/jordiae/psychec.git "${SOURCE_DIR}"
fi

git -C "${SOURCE_DIR}" fetch --quiet origin "${REVISION}"
git -C "${SOURCE_DIR}" checkout --quiet --detach "${REVISION}"
if git -C "${SOURCE_DIR}" apply --check "${SCRIPT_DIR}/psychec.patch"; then
    git -C "${SOURCE_DIR}" apply "${SCRIPT_DIR}/psychec.patch"
elif ! git -C "${SOURCE_DIR}" apply --reverse --check "${SCRIPT_DIR}/psychec.patch"; then
    echo "PsycheC source does not match the expected revision or patch" >&2
    exit 1
fi
cmake -S "${SOURCE_DIR}" -B "${SOURCE_DIR}/build"
cmake --build "${SOURCE_DIR}/build" --parallel "${BUILD_JOBS:-$(nproc)}"

test -x "${SOURCE_DIR}/psychecgen"
test -x "${SOURCE_DIR}/psychecsolver-exe"
echo "PsycheC installed in ${SOURCE_DIR}"
