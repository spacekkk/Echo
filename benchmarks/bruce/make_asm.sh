#!/usr/bin/env bash
set -euo pipefail

EXAMPLES_DIR="examples"

for dir in "$EXAMPLES_DIR"/*/; do
    task_name="$(basename "$dir")"

    c_file="$dir"/ref.c
    b_file="$dir"/ref.bin
   #s_file="$dir"/ref.s

    echo "Cleaning $task_name (keeping only .c files)..."
    find "$dir" -maxdepth 1 -type f ! -name 'ref.c' -delete

    clang -O3 -c "$c_file" -o "$b_file"
   #objdump -d --no-show-raw-insn "$b_file" > "$s_file"
done
