# PDec: Towards Perfect Decompilation

## Installation

Install the Python dependencies in the environment used to run PDec:

```bash
python -m pip install -r requirements.txt
```

The disassembler uses the prebuilt DDisasm wheel from PyPI. To install only
the disassembly dependency:

```bash
python -m pip install ddisasm
ddisasm --version
```

Load the project environment after activating the Python or Conda
environment:

```bash
source env.sh
```


## Project structure
- python : all python files, currently only support lifting to C
- scripts: scripts for training. Run install.sh under scripts/cc to install and compile all versions of compilers.
- tests: scripts for evaluation experiments
- models: scripts for download (download.sh) and llm serving (start_vllm.sh).
- webui: local Web workbench for Ghidra function discovery, selective decompilation, and assembly diff.

## Web UI

```bash
source env.sh
/home/jun/anaconda3/bin/python webui/app.py
```

Open <http://127.0.0.1:7860>. See `webui/README.md` for details.

## Experiments
Run the following command to setup the python environment
```bash
source env.sh
```

### Quick Start
TODO

### Main
```bash
# start a terminal, start server with 8 gpus
cd models/
./start_vllm.sh 8

# Then start a new terminal
cd tests/main
python decompile_pdec.py  -r 10 -b ../../benchmarks/human_eval
```
