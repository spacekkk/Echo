# PDec: Towards Perfect Decompilation

## Project structure
- lib and include: not helpful currently, for future program analysis
- python : all python files, currently only support lifting to C

## Experiments
Run the following command to setup the python environment
```bash
source env.sh
```

### Quick Start
TODO

### Main
```bash
# start a terminal 
cd models/
./start_vllm.sh

# Then start a new terminal
cd tests/
python decompile.py -n pdec-1.3b-sft -r 10 -b ../../benchmarks/human_eval
```




