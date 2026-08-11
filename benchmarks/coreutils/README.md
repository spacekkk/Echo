# coreutils exact-decompilation experiment

This benchmark uses GNU coreutils 9.11, builds every program with
`gcc-12 -O2`, copies the ELF executables, and runs `strip --strip-all`.
DDisasm recovers the functions from each stripped binary. Only anonymous
function names matching `FUN_[0-9A-Fa-f]+` are candidates.

Install DDisasm in the active Python or Conda environment and load the
project environment:

```bash
cd ../..
python -m pip install ddisasm
source env.sh
cd benchmarks/coreutils
ddisasm --version
```

Installing into `thirdparty/` is not required: PyPI provides a prebuilt
manylinux wheel containing the DDisasm executable. To use a custom DDisasm
build instead, set its absolute path:

```bash
export DDISASM=/absolute/path/to/ddisasm
```

Build all programs:

```bash
cd benchmarks/coreutils
./build.sh
```

Discover every `FUN_*`, generate one assembly file per unique assembly text,
report the exact line-count distribution, keep the inclusive interval 10--200,
and randomly select 200 functions without replacement from that length interval:

```bash
source ../../env.sh
python prepare_functions.py \
  --min-lines 10 \
  --max-lines 200 \
  --sample-count 200
```

Random sampling is the default. Pass `--seed 1234` for a reproducible random
sample, or `--sample-method uniform` to retain the previous approximately
uniform sampling over the line-count interval.

The line count is the number of non-empty lines returned by
`pdec.disassembler.DisAssembler.apply()`, including its first `func0` label.
Uniform selection is deterministic: it chooses a unique nearest function for
each of 200 evenly spaced target lengths. If multiple functions produce
identical assembly text, only the first function in deterministic task order is
kept; statistics and sampling therefore contain no duplicate assembly.

Important outputs:

- `.asm_all/`: deduplicated assembly for successfully disassembled `FUN_*`
- `all_functions.tsv`: all discovered `FUN_*` functions
- `asm_stats.tsv`: per-function byte size and assembly line count
- `line_distribution.tsv`: exact line-count frequency distribution
- `distribution_summary.txt`: percentile summary
- `selected_functions.tsv`: selected sample with target and actual lengths
- `functions.tsv`: selected manifest consumed by PDec

Run PDec only on the selected manifest:

```bash
./run_pdec.sh --jobs 16 --n-gpus 8
```
