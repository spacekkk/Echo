# Echo: Learning-based Matching Decompilation via Trusted Back Translation

## Installation

Echo is tested on Linux with Python 3.10+, GCC, CMake, a C++14 compiler, and
[Haskell Stack](https://docs.haskellstack.org/). In a clean environment:

On Debian/Ubuntu, install the common system dependencies first (use the
equivalent packages on other distributions):

```bash
sudo apt-get update
sudo apt-get install -y \
  build-essential cmake ninja-build wget tar patch bzip2 xz-utils \
  libc-bin coreutils
```

```bash
python -m pip install -r requirements.txt

# Install psychec, this improves reliability of Echo by making decompilation codes recompilable, skip if you have difficulty in installation.
# You should install haskellstack first, then perform this
./thirdparty/install_psychec.sh
source env.sh
```

`ECHO_REPO_ROOT` is the single configurable repository-root variable; `env.sh`
derives the compiler, model, and PsycheC paths from it. For the full evaluation
matrix, install the configured compilers (this can take several hours):

```bash
(cd scripts/cc && ./install.sh)
```

Download the neural model from Hugging Face:

```bash
(cd models && ./download.sh)
```

## Model serving

Start the model server in one terminal and keep it running. The arguments are
the model path, number of GPUs, and maximum model length:

```bash
source env.sh
cd models
./vllm.sh echo-1.3b 1 12288
```

Wait until vLLM is ready. The server listens on port `8000` by default.

## Quick start

Open another terminal and replace `YOUR_MODEL_SERVER` with the address of the
machine running vLLM (`127.0.0.1` when it is running locally):

```bash
# set up env variables
source env.sh

cd benchmarks/quick_start
mkdir -p .binary
gcc -O3 example.c -o .binary/quick_start
./.binary/quick_start

python ../../scripts/decompile/decompile_echo.py \
  --bench quick_start --server http://YOUR_MODEL_SERVER:8000 \
  --phase-1-rounds 1 --phase-2-rounds 1 --phase-3-rounds 0

gcc -O3 .decompile/quick_start.c verify.c -o verify_decompiled
./verify_decompiled
```

The final command prints `PASS` when decompilation succeeds. The optional Web
UI is started from the repository root with `python webui/app.py`.

## Run benchmarks
First, generate the binary using default compiler, e.g.
```bash
# set up env variables
source env.sh
# Repeat this for Synthesis and HumanEval
cd benchmarks/exebench
python gen_binary.py
```
For Mirai
```bash
cd benchmarks/mirai
./build.sh
python prepare_functions.py
```

You can run all 3 benchmarks under tests/main, e.g., 
```bash
cd tests/main

# This can be very time consuming
./run_echo.sh http://localhost:8000
```

Or you can run a single benchmark using the python script, e.g.,

```bash
cd tests/main

# Run the first 10 cases from synthesis, phase 3 disabled (NO LLM)
python ../../scripts/decompile/decompile_echo.py -b exebench --limit 10 --phase-3-rounds 0 --server http://localhost:8000

# Or specify concrete round numbers, phase 3 enabled (default is 5)
python ../../scripts/decompile/decompile_echo.py -b exebench --limit 10 --phase-1-rounds 2 --phase-2-rounds 2 --phase-3-rounds 1 --server http://localhost:8000
```
