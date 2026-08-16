# Mirai static exact-decompilation benchmark

This benchmark applies the same stripped-ELF pipeline as `../coreutils_built`
to the publicly released Mirai bot source. It is intended to test whether
results obtained on ordinary utilities transfer to real security-analysis
code containing network protocols, scanners, packet construction, checksums,
and process-control logic.

## Safety boundary

The workflow **only compiles and statically analyzes** the sample. It never
runs it. `build.sh` uses Mirai's `DEBUG` configuration (loopback C2), produces
only x86-64 files, and sets every output to mode `0644`, so it cannot be
launched directly. Do not change that mode or execute the files outside an
isolated malware-analysis environment. The benchmark contains offensive
packet-generation and scanning code because those functions are the static
analysis targets.

## Reproduce

```bash
./build.sh
source ../../env.sh
python prepare_functions.py \
  --sample-count 200 --sample-method random --seed 0
./run_pdec.sh --jobs 16 --n-gpus 8
python eval.py
```

By default the script uses PDec's GCC 9. Select another GCC either as the
first argument or through `MIRAI_CC`:

```bash
./build.sh /absolute/path/to/gcc-12
# Equivalent:
MIRAI_CC=/absolute/path/to/gcc-12 \
MIRAI_STRIP=/absolute/path/to/strip \
./build.sh
```

The compiler must produce x86-64 ELF files. `MIRAI_STRIP` defaults to the
`strip` found on `PATH`; set it when the chosen GCC needs matching binutils.

The source repository and immutable commit, compiler version, build flags,
and safety policy are recorded in `build-info.tsv`. The single configuration
closely follows the upstream x86 release strategy: GCC O3, omitted frame
pointers, per-function/data sections, dead-section removal, and complete symbol
stripping. It uses dynamic linking because this environment has no static libc;
that also prevents libc internals from dominating the malware benchmark. Using
one release-like configuration avoids overweighting the same source functions.
For GCC 10 and newer, `-fcommon` preserves the old compiler behavior expected
by Mirai's header-defined `LOCAL_ADDR` global.

## Paper/artifact notes

Call this a **source-rebuilt real malware-family benchmark**, not a captured
in-the-wild corpus. The distinction matters: it gives exact provenance and
reproducibility, while avoiding redistribution of opaque live samples. Report
per-optimization results as well as the aggregate, and keep the benign
`coreutils_built` results as a domain-shift baseline.

For artifact evaluation, archive the prepared benchmark at a permanent DOI,
retain the fixed upstream commit, document that no sample execution is needed,
and include the ethical/safety statement above.
