import os
import json
import time
import argparse
import subprocess
from tqdm import tqdm

from transformers import AutoTokenizer

from pdec.disassembler import DisAssembler
from pdec.compiler import Compiler
from pdec.utils import simplify_asm

# -------------------------
# main
# -------------------------
if __name__ == "__main__":
    model_path = "../../models/pdec-1.3b-sft-no-sketch"
    base_dir = os.path.dirname(os.path.abspath(__file__))
    model_path = os.path.join(base_dir, model_path)
    tokenizer = AutoTokenizer.from_pretrained(model_path)
    disasm = DisAssembler()

    bin_path = "../../benchmarks/human_eval/.binary/task_160.o"
    asm = disasm.apply(bin_path)
    print(asm)
    print(tokenizer(asm, return_tensors="pt")["input_ids"].numel())
