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

In each function-level benchmark except Mirai:
- `data.json`: ground-truth metadata and IO wrappers.
- `.source/<task>.c`: the complete normalized source used to build the task.
- `.binary/<task>.o`: the stripped binary image.
- `.asm_all/<task>.s`: complete DDisasm output for the image.
- `.s/<task>.s`: the filtered, normalized assembly for the function under test.
- The function under test is always named `func0`; filenames use `task_name`.
- `gen_binary.py`: regenerates all four artifacts above using the selected compiler configuration.
- eval.py: run this file to evaluate key metrics. You need to prepare the .decompile folder first (by running decompile.py under tests/main)
- gen_prior.py: generate pseudo codes under specified configuration. You can also use our pre-generated ones for gcc-12 O3.

Mirai retains its upstream tree under `.source`, stores complete program images,
and uses `functions.tsv` to select and normalize multiple functions from each
image. It is assembly-only and is never used for IO execution.

Evaluation first honors a `// Config:` prediction embedded in generated code.
If that configuration does not produce an exact assembly match, the benchmark
configuration is tried as a fallback. Non-Mirai benchmarks then run their IO
tests when neither compilation is an exact match.

Each `eval.py` accepts a `--model` flag that controls which predictions directory is read:
- `--model pdec` (default) → reads from `.decompile/`
- `--model slade` → reads from `.decompile_slade/`
- `--model <name>` → reads from `.decompile_<name>/`

This was added to support running multiple decompilers without overwriting each other's outputs.

