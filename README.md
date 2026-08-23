# Echo: Learning-based Matching Decompilation via Trusted Back Translation

## Installation

Echo is tested on Linux with Python 3.10+, GCC, CMake, a C++14 compiler, and
[Haskell Stack](https://docs.haskellstack.org/). In a clean environment:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -U pip
python -m pip install -r requirements.txt
./thirdparty/install_psychec.sh
source env.sh
```

`ECHO_REPO_ROOT` is the single configurable repository-root variable; `env.sh`
derives the compiler, model, and PsycheC paths from it. For the full evaluation
matrix, install the configured compilers (this can take several hours):

```bash
(cd scripts/cc && ./install.sh)
```

Download the neural model by specifying its Hugging Face repository:

```bash
export ECHO_MODEL_REPO=ORG/MODEL
(cd models && ./download.sh)
```

Serve `${ECHO_MODEL_ROOT}` with an OpenAI-compatible server such as vLLM.

## Quick start

```bash
cd benchmarks/quick_start
mkdir -p .binary
gcc -O3 example.c -o .binary/quick_start
python ../../scripts/decompile/decompile_echo.py \
  --bench quick_start --server http://localhost:8000 \
  --phase-1-rounds 1 --phase-2-rounds 1 --phase-3-rounds 0
gcc -O3 .decompile/quick_start.c verify.c -o verify_decompiled
./verify_decompiled
```

The final command prints `PASS` when decompilation succeeds. The optional Web
UI is started from the repository root with `python webui/app.py`.
