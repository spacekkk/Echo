#!/bin/bash
set -e

EXAMPLES_DIR="examples"

for dir in "$EXAMPLES_DIR"/*/; do
    # Get the task name from the folder name
    task_name=$(basename "$dir")
    ref_file="$dir/ref.c"

    if [[ -f "$ref_file" ]]; then
        echo "Compiling task: $task_name"

        # Compile to LLVM IR with -Oz
        clang -Oz -emit-llvm -S "$ref_file" -o "$dir/ir.ll"
        # Remove lines containing 'attributes #'
        sed -i '/attributes #[0-9]\+/d' "$dir/ir.ll"

      # # Compile to asm.s with -O3
      # clang -O3 -fno-verbose-asm -S "$ref_file" -o "$dir/asm.s"
        # Compile to asm.s with -O3
        clang -O3 -fno-verbose-asm -S "$dir/ir.ll" -o "$dir/asm.s"

    else
        echo "Skipping $task_name: no ref.c found"
    fi
done

