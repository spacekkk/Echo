# libssl benchmark

This benchmark builds the OpenSSL 3.5.7 LTS `libssl.so.3` shared library with
`gcc-12 -O3`, strips the resulting ELF with `strip --strip-all`, and discovers
all anonymous functions named `FUN_xxx` or `FUNC_xxx` with Ghidra.

The source checkout and build products live in ignored directories:

- `.source/openssl`
- `.build/openssl-3.5.7`
- `.binary/libssl.so.3`

Build the library and generate `functions.tsv`:

```bash
cd benchmarks/libssl
./build.sh
```

Run PDec over every function in the manifest:

```bash
python ../../tests/real/pdec_ssl.py --jobs 16 --n-gpus 8
```

To decompile only the first `K` manifest functions:

```bash
python ../../tests/real/pdec_ssl.py --limit 100 --jobs 16 --n-gpus 8
```

Additional arguments are passed directly to `tests/main/pdec_single.py`. For
example, a smaller inference run can be requested with:

```bash
python ../../tests/real/pdec_ssl.py \
  --jobs 16 \
  --n-gpus 8 \
  --init-repeat 2 \
  --init-rounds 1 \
  --repair-repeat 1 \
  --repair-rounds 1
```

Generate the Ghidra pseudocode cache required by LLM4Decompile v2:

```bash
python ../../tests/real/llm4dec_ssl.py --prepare-only
```

After installing `models/llm4dec-6.7b-v2` and starting its OpenAI-compatible
server, run the v2 baseline:

```bash
python ../../tests/real/llm4dec_ssl.py \
  --model llm4dec-6.7b-v2 \
  --server http://localhost:8000
```

Evaluate exact assembly matches in parallel. PDec predictions are read from
`.decompile`, while the v2 baseline is read from
`.decompile_llm4dec-v2`:

```bash
python eval.py --model pdec --jobs 16
python eval.py --model llm4dec-v2 --jobs 16
```

The exact-match denominator is every function in `functions.tsv`. Missing or
uncompilable predictions therefore count as failures. The report also includes
a compiled-only rate and can save per-function results with `--output`.

`strip --strip-all` cannot remove dynamic symbols required by a shared library.
Consequently, exported SSL APIs retain names; `functions.tsv` intentionally
selects only Ghidra-generated anonymous names.
