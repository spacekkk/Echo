# PDec: Towards Perfect Decompilation

## Project structure
- lib and include: not helpful currently, for future program analysis
- python : all python files, currently only support lifting to C
- scripts: scripts for training. Run install.sh under scripts/cc to install and compile all versions of compilers.
- tests: scripts for evaluation experiments
- models: scripts for download (download.sh) and llm serving (start_vllm.sh).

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

## Results
![results](figs/results.png)

