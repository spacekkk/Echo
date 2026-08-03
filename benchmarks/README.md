# Benchmarks

The function-level benchmarks include:
- Synthesis benchmark : 112 C programs
- Exebench : 200 C programs from real-world projects, 100 from test_real and 100 from test_synth
- Human Eval : 164 C programs from DecompileBench

The `libssl` real-world benchmark builds a stripped OpenSSL shared library and
uses `functions.tsv` to isolate all Ghidra-named `FUN_xxx`/`FUNC_xxx`
functions from the same ELF image. See `libssl/README.md` for build and PDec
commands.

All binaries are stripped using strip --strip-all -K

In each benchmark:
- data.json : contains the ground-truth C programs and wrapper functions for generating binaries.
- gen_binary.py : generate the binaries (in .binary folder) and c files (in .c folder). You can change the compiler and flags as you wish.
- eval.py: run this file to evaluate key metrics. You need to prepare the .decompile folder first (by running decompile.py under tests/main)
- gen_prior.py: generate pseudo codes under specified configuration. You can also use our pre-generated ones for gcc-12 O3.

Each `eval.py` accepts a `--model` flag that controls which predictions directory is read:
- `--model pdec` (default) → reads from `.decompile/`
- `--model slade` → reads from `.decompile_slade/`
- `--model <name>` → reads from `.decompile_<name>/`

This was added to support running multiple decompilers without overwriting each other's outputs.


