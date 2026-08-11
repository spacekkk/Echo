# PDec quick start

This example builds a small executable containing `func0`, runs PDec on that
function, and then compiles and functionally tests the decompiled C source.

## 1. Start the model server

From the repository root, load the project environment and start vLLM from
the `models` directory. Keep this terminal open while the server is running.

```bash
source env.sh
cd models
./start_vllm.sh 1
```

The argument is the number of GPUs. Increase it when using tensor parallelism.
Wait until vLLM reports that the server is ready before continuing.

## 2. Compile the example in another terminal

Open a new terminal, load the same environment, and compile the executable:

```bash
source env.sh
cd tests/quick_start
mkdir -p benchmark/.binary
gcc -O3 example.c -o benchmark/.binary/quick_start.o
./benchmark/.binary/quick_start.o
```

The expected output is:

```text
func0(7, 5) = 26
```

## 3. Decompile `func0`

With the current directory still set to `tests/quick_start`, invoke PDec
directly. The default command connects to the vLLM server started on the same
machine:

```bash
export DEFAULT_CC=gcc

python3 ../../scripts/decompile/decompile_pdec.py \
    --bench benchmark \
    --server http://127.0.0.1:8000 \
    --init-rounds 1 \
    --repair-rounds 1
```

For a server on another machine, replace `--server`. 

The generated source is
`benchmark/.decompile/quick_start.c`.

## 4. Check the decompiled function

Compile the generated function together with the test program, then run it:

```bash
gcc -O3 benchmark/.decompile/quick_start.c verify.c \
    -o benchmark/verify_decompiled
./benchmark/verify_decompiled
```

A successful run ends with:

```text
PASS: decompiled func0 passed all functional checks
```
