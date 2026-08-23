# Matching Decompilation Evaluation

This directory contains 62 assembly targets for evaluating matching
decompilation. The goal is to reconstruct each target as ordinary C source
whose recompiled machine code matches the corresponding target assembly as
closely as possible.

Important:
Your output code should be recompiled to the same assembly, do not only produce compilable code!

## Layout

- `asm/`: target assembly files. Treat these files as read-only inputs.
- `.decompile/`: reconstructed C files.
- `cc/`: compiler collection available for recompilation experiments.
- `eval.py`: run it for current score.

For every `asm/<stem>.s`, write the reconstruction to
`.decompile/<stem>.c`. Keep the one-to-one filename mapping so that results can
be evaluated automatically.

## Rules
1. Do not use inline assembly.
2. Do not modify the target files in `asm/`.
3. Place every reconstructed `.c` file in `.decompile/`
4. Try to recompile, compare the assembly difference and refine your decompilation.
5. Do not modify this file, do not access other directories.
6. You only have one chance, please refine your decompilation as much as possible before return

Use a separate temporary directory for compiler outputs so `.decompile/`
remains a clean collection of final C reconstructions.
