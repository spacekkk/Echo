
import re
import subprocess
import editdistance
import difflib
import time
import random
from pdec.utils import *
from collections import Counter

BB_TAG = ".LBB_"

def get_asm_ops_ordered(asm : str):
    assert asm != None
    asm_text, _ = asm.split(sec_tag)
    asm_text = asm_text.replace("\t", " ")
    lines = asm_text.split("\n")
    ops = []
    for line in lines:
        if line.startswith(BB_TAG):
            ops.append(line)
        else:
            op = line.lstrip().split(" ")[0]
            ops.append(op)
    return "\n".join(ops)

def get_asm_cfg_structure(asm: str):
    assert asm != None
    asm_text, _ = asm.split(sec_tag)
    asm_text = asm_text.replace("\t", " ")
    lines = asm_text.split("\n")
    res = []
    for line in lines:
        if BB_TAG not in line:
            continue
        res.append(line)
    return "\n".join(res)


def get_asm_block_ops(asm : str):
    assert asm != None
    asm_text, _ = asm.split(sec_tag)
    asm_text = asm_text.replace("\t", " ")
    lines = asm_text.split("\n")
    blocks = []
    block2ops = {}
    cur_block = ""
    for line in lines:
        if line.startswith(BB_TAG):
            blocks.append(line)
            block2ops[line] = [line]
            cur_block = line
        else:
            if len(block2ops) == 0:
                continue
            op = line.lstrip().split(" ")[0]
            block2ops[cur_block].append(op)
    res = []
    for block in blocks:
        res.append(block2ops[block])
    return res

def check_asm_ops_ordered(asm1: str, asm2: str):
    asm1_ops_ordered = get_asm_ops_ordered(asm1)
    asm2_ops_ordered = get_asm_ops_ordered(asm2)
    return asm1_ops_ordered == asm2_ops_ordered


def check_asm_ops_unordered(asm1: str, asm2: str):
    asm1_block_ops = get_asm_block_ops(asm1)
    asm2_block_ops = get_asm_block_ops(asm2)
    if len(asm1_block_ops) != len(asm2_block_ops):
        return False
    for block1, block2 in zip(asm1_block_ops, asm2_block_ops):
        if Counter(block1) != Counter(block2):
            return False
    return True

def check_asm_cfg_structure(asm1: str, asm2: str):
    asm1_cfg_structure = get_asm_cfg_structure(asm1)
    asm2_cfg_structure = get_asm_cfg_structure(asm2)
    return asm1_cfg_structure == asm2_cfg_structure


    