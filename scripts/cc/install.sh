#!/usr/bin/env bash
set -e
set -o pipefail

############################################
# Configuration
############################################
PREFIX="$PWD"
SRC="$PREFIX/compiler_src"
NPROC=32
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"
COMPILER_CONFIG="$PROJECT_ROOT/compilers.py"

read_compiler_versions() {
  python3 - "$COMPILER_CONFIG" "$1" <<'PY'
import importlib.util
import sys

spec = importlib.util.spec_from_file_location("echo_compiler_config", sys.argv[1])
if spec is None or spec.loader is None:
    raise ImportError(f"Cannot load compiler configuration: {sys.argv[1]}")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
config = module.compiler_config

print("\n".join(config[sys.argv[2]]["compilers"].values()))
PY
}

mapfile -t GCC_VERSIONS < <(read_compiler_versions gcc)
mapfile -t CLANG_VERSIONS < <(read_compiler_versions clang)

############################################
# Logging functions: output must go to stderr.
############################################
log() {
  echo -e "\n\033[1;34m[INFO]\033[0m $1" >&2
}

warn() {
  echo -e "\n\033[1;33m[WARN]\033[0m $1" >&2
}

err() {
  echo -e "\n\033[1;31m[ERROR]\033[0m $1" >&2
}

############################################
# Directory resolution
############################################
resolve_dir() {
  local path="$1"

  mkdir -p "$path"

  if command -v readlink >/dev/null 2>&1; then
    readlink -f "$path"
  else
    cd "$path"
    pwd -P
  fi
}

############################################
# Basic dependency checks
############################################
need_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    err "Required command not found: $cmd"
    exit 1
  fi
}

check_basic_deps() {
  log "Checking basic dependencies"

  need_cmd wget
  need_cmd tar
  need_cmd make
  need_cmd cmake
  need_cmd ninja
  need_cmd ldd
  need_cmd patch
  need_cmd python3
  need_cmd sha512sum

  if command -v gcc >/dev/null 2>&1; then
    gcc --version | head -1
  else
    warn "System gcc not found. Building GCC from source may fail."
  fi

  if command -v g++ >/dev/null 2>&1; then
    g++ --version | head -1
  else
    warn "System g++ not found. Building GCC from source may fail."
  fi
}

apply_source_patch() {
  local patch_file="$1"

  if patch -p1 --forward --dry-run < "$patch_file" >/dev/null 2>&1; then
    patch -p1 --forward < "$patch_file"
  elif ! patch -p1 --reverse --dry-run < "$patch_file" >/dev/null 2>&1; then
    err "Cannot apply compatibility patch: $patch_file"
    exit 1
  fi
}

download_gcc_prerequisites() {
  local downloader="./contrib/download_prerequisites"

  if [ ! -x "$downloader" ]; then
    err "GCC prerequisite downloader not found: $PWD/$downloader"
    exit 1
  fi

  log "Downloading GCC prerequisites (GMP, MPFR, and MPC)"
  "$downloader" --no-isl
}

verify_archive_integrity() {
  local archive="$1"

  log "Checking archive integrity: $archive"

  if ! tar -tf "$archive" >/dev/null; then
    err "Archive integrity check failed: $archive"
    return 1
  fi

  log "Archive integrity check passed: $archive"
}

ensure_archive_integrity() {
  local archive="$1"
  local url="$2"

  if verify_archive_integrity "$archive"; then
    return 0
  fi

  warn "Deleting incomplete archive and downloading it again: $archive"
  rm -f "$archive"

  if ! wget -O "$archive" "$url"; then
    rm -f "$archive"
    err "Failed to download archive: $url"
    return 1
  fi

  if ! verify_archive_integrity "$archive"; then
    rm -f "$archive"
    err "Redownloaded archive is still incomplete: $archive"
    return 1
  fi
}

############################################
# GCC: build from source, install, and clean up sources.
############################################
install_gcc() {
  local ver="$1"
  local major="${ver%%.*}"
  local install_dir="$PREFIX/gcc/$major"
  local archive=""

  if [ -x "$install_dir/bin/gcc" ]; then
    log "gcc-$ver already installed, skip"
    return
  fi

  log "Installing gcc-$ver from source, C-only"

  cd "$SRC"

  for extension in tar.xz tar.bz2 tar.gz; do
    if [ -f "gcc-$ver.$extension" ]; then
      archive="gcc-$ver.$extension"
      break
    fi
  done

  if [ -z "$archive" ]; then
    for extension in tar.xz tar.bz2 tar.gz; do
      archive="gcc-$ver.$extension"
      if wget "https://ftp.gnu.org/gnu/gcc/gcc-$ver/$archive"; then
        break
      fi
      rm -f "$archive"
      archive=""
    done
  fi

  if [ -z "$archive" ]; then
    err "No source archive found for gcc-$ver"
    exit 1
  fi

  ensure_archive_integrity \
    "$archive" \
    "https://ftp.gnu.org/gnu/gcc/gcc-$ver/$archive" || exit 1

  # A previous interrupted extraction can leave the source directory present
  # but incomplete.  Reusing it would fail later with a misleading
  # "../configure: No such file or directory" error.
  if [ -d "gcc-$ver" ] && [ ! -x "gcc-$ver/configure" ]; then
    warn "gcc-$ver source directory is incomplete; extracting it again"
    rm -rf "gcc-$ver"
  fi

  if [ ! -d "gcc-$ver" ]; then
    tar xf "$archive"
  fi

  cd "gcc-$ver"

  case "$ver" in
    3.4.6) apply_source_patch "$PROJECT_ROOT/scripts/cc/gcc-3.4.6-modern-glibc.patch" ;;
    4.8.5) apply_source_patch "$PROJECT_ROOT/scripts/cc/gcc-4.8.5-modern-glibc.patch" ;;
  esac

  # Build against the prerequisite versions selected and checksummed by this
  # GCC release. This keeps the install independent of distro development
  # packages such as libmpfr-dev and libmpc-dev.
  download_gcc_prerequisites

  rm -rf build
  mkdir -p build
  cd build

  configure_args=(
    "--prefix=$install_dir"
    --disable-multilib
    --enable-languages=c
  )

  if [ "$major" -ge 4 ]; then
    configure_args+=(--disable-bootstrap)
  fi

  if [ "$major" -eq 4 ]; then
    CXX="g++ -std=gnu++98" ../configure "${configure_args[@]}"
  else
    ../configure "${configure_args[@]}"
  fi

  make -j"$NPROC"
  make install

  log "gcc-$ver installed to $install_dir"

  cd "$SRC"
  log "Cleaning gcc-$ver source directory"
  rm -rf "gcc-$ver"

  "$install_dir/bin/gcc" --version | head -1
}

############################################
# Automatic discovery of prebuilt Clang assets
############################################
find_clang_prebuilt_asset() {
  local ver="$1"
  local api_url="https://api.github.com/repos/llvm/llvm-project/releases/tags/llvmorg-$ver"
  local json_file="$SRC/llvmorg-$ver.release.json"

  log "Fetching GitHub release asset list for llvmorg-$ver"

  # Always refresh to avoid reusing an incorrect or incomplete cached JSON file.
  rm -f "$json_file"

  if ! wget -q -O "$json_file" "$api_url"; then
    rm -f "$json_file"
    warn "Failed to fetch GitHub release metadata; using source build"
    return 1
  fi

  python3 - "$json_file" "$ver" <<'PY'
import json
import sys

json_file = sys.argv[1]
ver = sys.argv[2]

try:
    with open(json_file, "r", encoding="utf-8") as f:
        data = json.load(f)
except Exception as e:
    print(f"Failed to parse GitHub release json: {e}", file=sys.stderr)
    sys.exit(1)

assets = data.get("assets", [])
names = []

for a in assets:
    name = a.get("name", "")
    url = a.get("browser_download_url", "")
    if name and url:
        names.append((name, url))

# Select a legacy clang+llvm Linux x86_64 tarball.  Do not select the large
# LLVM-<version>-Linux-X64 package; versions that only provide that package
# should fall back to a source build.
# Exclude sources, macOS, Windows, ARM, and signature files.
candidates = []

for name, url in names:
    lname = name.lower()

    if not name.startswith(f"clang+llvm-{ver}"):
        continue

    if not (
        lname.endswith(".tar.xz")
        or lname.endswith(".tar.gz")
        or lname.endswith(".tgz")
    ):
        continue

    if "linux" not in lname:
        continue

    if not ("x86_64" in lname or "x64" in lname):
        continue

    bad_tokens = [
        "aarch64",
        "arm64",
        "apple",
        "darwin",
        "macos",
        "win",
        "windows",
        ".sig",
    ]

    if any(tok in lname for tok in bad_tokens):
        continue

    score = 0

    # Prefer assets closest to Ubuntu 22.04, then fall back to older versions.
    # This is only a binary-selection heuristic; the host need not run Ubuntu.
    if "ubuntu-22.04" in lname:
        score += 60
    elif "ubuntu-20.04" in lname:
        score += 50
    elif "ubuntu-18.04" in lname:
        score += 40
    elif "ubuntu-16.04" in lname:
        score += 30
    elif "linux-gnu" in lname:
        score += 20
    elif "linux" in lname:
        score += 10

    if "x86_64-linux-gnu" in lname:
        score += 10

    candidates.append((score, name, url))

if not candidates:
    print("Available assets:", file=sys.stderr)
    for name, _ in names:
        print(f"  {name}", file=sys.stderr)
    sys.exit(1)

candidates.sort(key=lambda x: (x[0], x[1]), reverse=True)
_, name, url = candidates[0]

# stdout contains exactly two lines:
# Line 1: asset name
# Line 2: download URL
print(name)
print(url)
PY
}

############################################
# Link and runtime checks for the prebuilt Clang platform
############################################
check_one_binary_linkage() {
  local bin="$1"

  if [ ! -x "$bin" ]; then
    err "Binary does not exist or is not executable: $bin"
    return 1
  fi

  log "Checking dynamic linkage: $bin"

  local ldd_out
  ldd_out="$(ldd "$bin" 2>&1 || true)"

  echo "$ldd_out"

  if echo "$ldd_out" | grep -q "not found"; then
    err "Missing shared libraries for: $bin"
    return 1
  fi

  return 0
}

check_clang_prebuilt() {
  local ver="$1"
  local install_dir="$2"
  local clang_bin="$install_dir/bin/clang"
  local clangpp_bin="$install_dir/bin/clang++"

  log "Checking clang-$ver prebuilt compatibility on current platform"

  check_one_binary_linkage "$clang_bin" || return 1

  if [ -x "$clangpp_bin" ]; then
    check_one_binary_linkage "$clangpp_bin" || return 1
  fi

  "$clang_bin" --version || return 1

  local test_dir
  test_dir="$(mktemp -d "/tmp/clang-prebuilt-check-$ver-XXXXXX")"

  cat > "$test_dir/test.c" <<'EOF'
#include <stdio.h>

int main(void) {
  puts("clang-prebuilt-check-ok");
  return 0;
}
EOF

  log "Checking whether clang-$ver can compile and link a C program"

  "$clang_bin" "$test_dir/test.c" -O2 -o "$test_dir/test" || {
    err "clang-$ver failed to compile/link a minimal C program"
    rm -rf "$test_dir"
    return 1
  }

  "$test_dir/test" | grep -q "clang-prebuilt-check-ok" || {
    err "compiled test program did not run correctly"
    rm -rf "$test_dir"
    return 1
  }

  rm -rf "$test_dir"

  local tools=(
    "llvm-objdump"
    "llvm-dis"
    "llc"
    "opt"
  )

  local tool
  for tool in "${tools[@]}"; do
    if [ -x "$install_dir/bin/$tool" ]; then
      check_one_binary_linkage "$install_dir/bin/$tool" || return 1
      "$install_dir/bin/$tool" --version >/dev/null 2>&1 || {
        err "$tool exists but cannot run: $install_dir/bin/$tool"
        return 1
      }
    else
      warn "$tool not found in clang-$ver prebuilt package"
    fi
  done

  log "clang-$ver prebuilt passed compatibility check"
  return 0
}

############################################
# Clang: prefer an official prebuilt archive and verify it.
############################################
install_clang_prebuilt() {
  local ver="$1"
  local major="${ver%%.*}"

  local clang_root
  clang_root="$(resolve_dir "$PREFIX/clang")"

  local install_dir="$clang_root/$major"
  local asset_info
  local asset
  local url
  local extract_tmp
  local extracted_path
  local extracted_count

  if [ -x "$install_dir/bin/clang" ]; then
    log "clang-$ver already installed, checking existing installation"

    if check_clang_prebuilt "$ver" "$install_dir"; then
      log "existing clang-$ver is valid, skip"
      return
    else
      err "existing clang-$ver is invalid, removing it"
      rm -rf "$install_dir"
    fi
  fi

  log "Installing clang-$ver from official prebuilt binary"
  log "Clang logical root: $PREFIX/clang"
  log "Clang real root:    $clang_root"

  cd "$SRC"

  if ! asset_info="$(find_clang_prebuilt_asset "$ver")"; then
    warn "No official Linux x86_64 prebuilt asset found for clang-$ver"
    return 1
  fi

  asset="$(printf '%s\n' "$asset_info" | sed -n '1p')"
  url="$(printf '%s\n' "$asset_info" | sed -n '2p')"

  if [ -z "$asset" ] || [ -z "$url" ]; then
    err "Failed to parse asset/url for clang-$ver"
    err "asset_info was:"
    printf '%s\n' "$asset_info" >&2
    return 1
  fi

  log "Selected asset for clang-$ver: $asset"
  log "Download URL: $url"

  if [ ! -f "$asset" ]; then
    log "Downloading $asset"
    wget -O "$asset" "$url" || {
      rm -f "$asset"
      return 1
    }
  else
    log "$asset already exists, skip download"
  fi

  ensure_archive_integrity "$asset" "$url" || return 1

  mkdir -p "$clang_root"

  extract_tmp="$clang_root/.extract-clang-$ver"

  rm -rf "$install_dir"
  rm -rf "$extract_tmp"
  mkdir -p "$extract_tmp"

  log "Extracting $asset into temporary directory: $extract_tmp"
  tar xf "$asset" -C "$extract_tmp" || {
    rm -rf "$extract_tmp"
    return 1
  }

  extracted_count="$(find "$extract_tmp" -mindepth 1 -maxdepth 1 -type d | wc -l)"

  if [ "$extracted_count" -ne 1 ]; then
    err "Expected exactly one top-level directory after extracting $asset, got $extracted_count"
    err "Actual extracted content:"
    ls -la "$extract_tmp" >&2 || true
    rm -rf "$extract_tmp"
    return 1
  fi

  extracted_path="$(find "$extract_tmp" -mindepth 1 -maxdepth 1 -type d | sed -n '1p')"

  if [ -z "$extracted_path" ] || [ ! -d "$extracted_path" ]; then
    err "Failed to detect extracted directory for $asset"
    ls -la "$extract_tmp" >&2 || true
    rm -rf "$extract_tmp"
    return 1
  fi

  log "Detected extracted directory: $extracted_path"
  log "Moving $extracted_path -> $install_dir"

  mv "$extracted_path" "$install_dir"
  rm -rf "$extract_tmp"

  if ! check_clang_prebuilt "$ver" "$install_dir"; then
    err "clang-$ver prebuilt is not compatible with current platform"
    err "Removing invalid installation: $install_dir"
    rm -rf "$install_dir"
    return 1
  fi

  log "clang-$ver installed to $install_dir"
}

############################################
# Clang source fallback: used when no matching prebuilt package exists or the
# package cannot run on this host.
############################################
install_clang_source() {
  local ver="$1"
  local major="${ver%%.*}"
  local clang_root
  clang_root="$(resolve_dir "$PREFIX/clang")"
  local install_dir="$clang_root/$major"
  local archive="llvm-project-$ver.src.tar.xz"
  local source_dir="$SRC/llvm-project-$ver.src"
  local url="https://github.com/llvm/llvm-project/releases/download/llvmorg-$ver/$archive"

  log "Building clang-$ver from source"
  cd "$SRC"

  if [ ! -f "$archive" ]; then
    wget -O "$archive" "$url"
  fi
  ensure_archive_integrity "$archive" "$url" || return 1

  if [ ! -d "$source_dir" ]; then
    tar xf "$archive"
  fi

  rm -rf "$source_dir/build" "$install_dir"
  cmake -S "$source_dir/llvm" -B "$source_dir/build" -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="$install_dir" \
    -DLLVM_ENABLE_PROJECTS=clang \
    -DLLVM_TARGETS_TO_BUILD=X86 \
    -DLLVM_INCLUDE_TESTS=OFF \
    -DLLVM_INCLUDE_EXAMPLES=OFF \
    -DLLVM_INCLUDE_BENCHMARKS=OFF
  cmake --build "$source_dir/build" --parallel "$NPROC"
  cmake --install "$source_dir/build"

  "$install_dir/bin/clang" --version
  log "clang-$ver installed from source to $install_dir"
  rm -rf "$source_dir"
}

install_clang() {
  local ver="$1"
  local major="${ver%%.*}"
  local clang_root
  clang_root="$(resolve_dir "$PREFIX/clang")"
  local install_dir="$clang_root/$major"

  if [ -x "$install_dir/bin/clang" ] && check_clang_prebuilt "$ver" "$install_dir"; then
    log "clang-$ver already installed, skip"
    return
  fi

  if install_clang_prebuilt "$ver"; then
    return
  fi

  warn "clang-$ver prebuilt is unavailable or incompatible; falling back to source"
  rm -rf "$install_dir"
  install_clang_source "$ver"
}

############################################
# Clean up failed downloads and partial directories.
############################################
cleanup_bad_download_names() {
  log "Cleaning possible bad wget residue files"

  if [ -d "$SRC" ]; then
    find "$SRC" -maxdepth 1 -type f -name '%*' -print -delete || true
  fi
}

cleanup_partial_clang_dirs() {
  log "Cleaning partial clang extracted directories"

  local clang_root
  clang_root="$(resolve_dir "$PREFIX/clang")"

  find "$clang_root" -maxdepth 1 -type d -name 'clang+llvm-*' -print -exec rm -rf {} + || true
  find "$clang_root" -maxdepth 1 -type d -name '.extract-clang-*' -print -exec rm -rf {} + || true
}

############################################
# Main flow
############################################
log "Creating directories"
mkdir -p "$PREFIX" "$SRC" "$PREFIX/gcc"

# Do not force mkdir "$PREFIX/clang" because it may already be a symlink.
resolve_dir "$PREFIX/clang" >/dev/null

cleanup_bad_download_names
cleanup_partial_clang_dirs
check_basic_deps

log "Installing GCC toolchains"
for ver in "${GCC_VERSIONS[@]}"; do
  install_gcc "$ver"
done

log "Installing Clang toolchains (source fallback when needed)"
for ver in "${CLANG_VERSIONS[@]}"; do
  install_clang "$ver"
done

log "All toolchains installed successfully"

echo
echo "Installed GCC:"
ls -d "$PREFIX/gcc/"* 2>/dev/null || true

echo
echo "Installed Clang logical path:"
ls -la "$PREFIX/clang" 2>/dev/null || true

echo
echo "Installed Clang real path:"
CLANG_REAL_ROOT="$(resolve_dir "$PREFIX/clang")"
ls -d "$CLANG_REAL_ROOT/"* 2>/dev/null || true
