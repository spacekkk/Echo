# PDec: Towards Perfect Decompilation

## Project structure
- lib and include: not helpful currently, for future program analysis
- python : all python files, currently only support lifting to C

## Quick Start
```bash
source env.sh
cd tests/quick_start/
# Generate binary
clang -O3 -c kernel.c -o kernel.o
# Lift, need export OPENAI_API_KEY=xxxx first
python3 ../../scripts/lift.py --bin kernel.o --name mytask --out res.c
# Check results
./exe.sh
```



