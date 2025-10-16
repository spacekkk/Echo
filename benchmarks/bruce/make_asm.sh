#!/usr/bin/env bash
set -euo pipefail

EXAMPLES_DIR="examples"

for dir in "$EXAMPLES_DIR"/*/; do
    task_name="$(basename "$dir")"

    c_file="$dir"/ref.c
    b_file="$dir"/ref.o
   #s_file="$dir"/ref.s

    echo "================================================"
    echo "Cleaning $task_name (keeping only .c files)..."
    find "$dir" -maxdepth 1 -type f ! -name 'ref.c' -delete

   #clang -O3 -c "$c_file" -o "$b_file"
    gcc -O3 -c "$c_file" -o "$b_file"

    # Real disassembly
   #objdump -d --no-show-raw-insn "$b_file" > "$s_file"
    
   # Ideal but not practical assembly
   #s_file="$dir"/ref.s
   #clang -O3 -S "$c_file" -o "$s_file"
done
