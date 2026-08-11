# PDec: Towards Perfect Decompilation

## Installation

Install the Python dependencies in the environment used to run PDec:

```bash
python -m pip install -r requirements.txt
```

Load the project environment after activating the Python or Conda
environment:

```bash
source env.sh
```

Install all/selected compilers
```bash
cd scripts/cc
./install.sh
```



## Project structure
- python : all python files, currently only support lifting to C
- scripts: scripts for training and decompilation. 
- tests: scripts for evaluation experiments
- models: scripts for download (download.sh) and llm serving (start_vllm.sh).
- webui: local Web workbench for DDisasm function discovery, selective decompilation, and assembly diff.

## Web UI

Start the model server in one terminal:

```bash
source env.sh
cd models
# 8 is gpu number
./start_vllm.sh 8
```

Then start the local workbench from the repository root in another terminal:

```bash
python webui/app.py
```

Open <http://127.0.0.1:7860>. Upload an ELF binary (or enter a path local to
the Web UI host), select a discovered function, adjust the model/compiler
settings if needed, and click **Decompile**. The default model endpoint is
`http://localhost:8000` and can be changed under **Runtime Settings**.

To listen on every network interface or use a different port:

```bash
python webui/app.py --host 0.0.0.0 --port 7860
```

When the service runs on a remote machine, either access that host and port
directly or forward it locally with `ssh -L 7860:127.0.0.1:7860 HOST`. Uploaded
files and intermediate results are stored in `/tmp/pdec-web` by default; set
`PDEC_WEB_DATA` to select another directory. See [`webui/README.md`](webui/README.md)
for the complete workflow.

## Experiments
Run the following command to setup the python environment
```bash
source env.sh
```

### Quick Start

This example compiles a small executable containing `func0`, decompiles that
function with PDec, and functionally checks the generated C source.

First, start the model server from the repository root and keep it running:

```bash
source env.sh
cd models
./start_vllm.sh 1
```

The argument is the number of GPUs; increase it when using tensor parallelism.
Wait until vLLM is ready, then open another terminal and compile the example:

```bash
source env.sh
cd tests/quick_start
mkdir -p benchmark/.binary
gcc -O3 example.c -o benchmark/.binary/quick_start.o
./benchmark/.binary/quick_start.o
```

Expected output:

```text
func0(7, 5) = 26
```

With the current directory still set to `tests/quick_start`, decompile the
example. Replace `--server` if vLLM is running on another host.

```bash
export DEFAULT_CC=gcc

python3 ../../scripts/decompile/decompile_pdec.py \
    --bench benchmark \
    --server http://127.0.0.1:8000 \
    --init-rounds 1 \
    --repair-rounds 1
```

The generated source is `benchmark/.decompile/quick_start.c`. Compile it with
the functional test and run the result:

```bash
gcc -O3 benchmark/.decompile/quick_start.c verify.c \
    -o benchmark/verify_decompiled
./benchmark/verify_decompiled
```

A successful run ends with:

```text
PASS: decompiled func0 passed all functional checks
```

The standalone version of this guide is available at
[`tests/quick_start/README.md`](tests/quick_start/README.md).

### Main
```bash
# start a terminal, start server with 8 gpus
cd models/
./start_vllm.sh 8

# Then start a new terminal
cd tests/main
python decompile_pdec.py  -r 10 -b ../../benchmarks/human_eval
```
