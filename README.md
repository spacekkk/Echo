# PDec: Towards Perfect Decompilation

## Installation

Install the Python dependencies in the environment used to run PDec:

```bash
python -m pip install -r requirements.txt
```

Install all/selected compilers, this may take several hours.
You can modify compilers.py if you only test on a few compilers.
```bash
cd scripts/cc
./install.sh
```

Download the model, make sure the model is available.
```bash
cd models
./dowload.sh
```

## Model Serving
Start the model server in one terminal:

```bash
# You can modify your default compiler and flag here
source env.sh
# Launch an 8 gpu server
cd models
./start_vllm.sh 8
```
Wait until vLLM is ready.

## Quick Start

This example compiles a small executable containing `func0`.

```bash
cd benchmarks/quick_start
mkdir .binary
gcc -O3 example.c -o .binary/quick_start
./.binary/quick_start
```

Expected output:

```text
func0(7, 5) = 26
```

Decompile it:

```bash
# 1 round of neural decompilation, 1 round of refinement, and do not use general purpose LLMs
python3 ../../scripts/decompile/decompile_pdec.py \
    --bench quick_start \
    --server http://YOUR_MODEL_SERVER:8000 \
    --phase-1-rounds 1 \
    --phase-2-rounds 1 \
    --phase-3-rounds 0
```
This example should be exactly matched.

The generated source `.decompile/quick_start.c`. Compile it with the functional test and run the result:

```bash
gcc -O3 .decompile/quick_start.c verify.c -o benchmark/verify_decompiled
./verify_decompiled
```

A successful run ends with:

```text
PASS: decompiled func0 passed all functional checks
```

## Web UI
You can also decompile the quick start example using web ui.
Start the local workbench from the repository root in another terminal:

```bash
python webui/app.py
```

Open <http://127.0.0.1:7860>.
The default model server is `http://localhost:8000` and can be changed under **Runtime Settings**.
Upload an ELF binary and select a discovered function, click **Decompile**. 

