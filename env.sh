PDEC_REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
export PYTHONPATH=$PDEC_REPO_ROOT/python:$PYTHONPATH
export LIBCLANG_PATH=$PDEC_REPO_ROOT/scripts/cc/clang/14/lib/libclang.so
export DEFAULT_CC="gcc-12"
export DEFAULT_CC_FLAG="-O3"
