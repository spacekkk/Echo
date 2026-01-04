#!/usr/bin/env bash
set -e
set -o pipefail

############################################
# 配置区
############################################
PREFIX=$PWD
SRC="$PREFIX/src"
NPROC=32

GCC_VERSIONS=(
  "9.5.0"
  "10.5.0"
  "11.2.0"
  "12.3.0"
  "13.2.0"
)

# Clang（LLVM 源码编译）
CLANG_VERSIONS=(
  "10.0.1"
  "11.1.0"
  "12.0.1"
  "13.0.1"
  "14.0.6"
  "15.0.7"
  "16.0.6"
)

############################################
# 函数定义
############################################
log() {
  echo -e "\n\033[1;34m[INFO]\033[0m $1"
}

############################################
# GCC：编译 + 安装 + 清理源码
############################################
install_gcc() {
  local ver="$1"
  local major="${ver%%.*}"
  local install_dir="$PREFIX/gcc/$major"

  if [ -x "$install_dir/bin/gcc" ]; then
    log "gcc-$ver already installed, skip"
    return
  fi

  log "Installing gcc-$ver (C-only)"

  cd "$SRC"

  if [ ! -f "gcc-$ver.tar.xz" ]; then
    wget https://ftp.gnu.org/gnu/gcc/gcc-$ver/gcc-$ver.tar.xz
  fi

  if [ ! -d "gcc-$ver" ]; then
    tar xf gcc-$ver.tar.xz
  fi

  cd "gcc-$ver"

  # ./contrib/download_prerequisites   # 已手动解决，保持注释

  mkdir -p build
  cd build

  ../configure \
    --prefix="$install_dir" \
    --disable-multilib \
    --enable-languages=c

  make -j"$NPROC"
  make install

  log "gcc-$ver installed to $install_dir"

  ############################################
  # 清理源码
  ############################################
  cd "$SRC"
  log "Cleaning gcc-$ver source directory"
  rm -rf "gcc-$ver"
}

############################################
# Clang：源码编译 + 安装 + 清理源码
############################################
install_clang() {
  local ver="$1"
  local major="${ver%%.*}"
  local install_dir="$PREFIX/clang/$major"
  local src_dir="$SRC/llvm-project-$ver"

  if [ -x "$install_dir/bin/clang" ]; then
    log "clang-$ver already installed, skip"
    return
  fi

  log "Installing clang-$ver from source"

  cd "$SRC"

  if [ ! -d "$src_dir" ]; then
    git clone \
      --branch "llvmorg-$ver" \
      --depth 1 \
      https://github.com/llvm/llvm-project.git \
      "$src_dir"
  fi

  mkdir -p "$src_dir/build"
  cd "$src_dir/build"

cmake -G Ninja ../llvm \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$install_dir" \
  -DLLVM_ENABLE_PROJECTS="clang" \
  -DLLVM_TARGETS_TO_BUILD="X86" \
  -DLLVM_ENABLE_TERMINFO=OFF \
  -DLLVM_ENABLE_ZLIB=OFF \
  -DLLVM_ENABLE_LIBXML2=OFF \
  -DLLVM_ENABLE_BENCHMARKS=OFF \
  -DLLVM_BUILD_TESTS=OFF \
  -DLLVM_BUILD_EXAMPLES=OFF \
  -DLLVM_INCLUDE_TESTS=OFF

  ninja -j"$NPROC"
  ninja install

  log "clang-$ver installed to $install_dir"

  ############################################
  # 清理源码
  ############################################
  cd "$SRC"
  log "Cleaning llvm-project-$ver source directory"
  rm -rf "$src_dir"
}

############################################
# 主流程
############################################
log "Creating directories"
mkdir -p "$PREFIX" "$SRC" "$PREFIX/gcc" "$PREFIX/clang"

log "Installing GCC toolchains"
for ver in "${GCC_VERSIONS[@]}"; do
  install_gcc "$ver"
done

log "Installing Clang toolchains"
for ver in "${CLANG_VERSIONS[@]}"; do
  install_clang "$ver"
done

log "All toolchains installed successfully"

echo "Installed GCC:"
ls -d "$PREFIX/gcc/"* 2>/dev/null || true

echo "Installed Clang:"
ls -d "$PREFIX/clang/"* 2>/dev/null || true