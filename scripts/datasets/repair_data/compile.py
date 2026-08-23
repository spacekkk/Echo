import zstandard as zstd
from tqdm import tqdm
import json
import os
import io
import pickle

import tempfile
import shutil

from echo.compiler import Compiler
from echo.configs import Config, name2compiler
from echo.utils import *
from echo.normalize import normalize_c_code

import multiprocessing
import random
import math
import argparse


def compile_one(arg):
    code, pred, _, _ = arg
    try:
        code = normalize_c_code(code)
        pred = normalize_c_code(pred)
    except Exception as ex:
        print(str(ex)[:100])
        return None
    config = Config()
    config.sample()
    conf = config.to_str()
    cc = Compiler()
    if pred == None:
        return None
    if code == None:
        return None
    pred_asm = cc.apply(pred, config)
    if pred_asm == None:
        return None
    asm = cc.apply(code, config)
    dist = edit_dist(pred_asm, asm)
    if asm == pred_asm:
        return None
    tmp = [code, pred, asm, pred_asm, conf, dist]
    return tmp

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Sample repair data.")
    parser.add_argument("-i", "--idx", type = int, required = True)
    parser.add_argument("-d", "--dir", type = str, required = True)
    args = parser.parse_args()
    print(args)
    to_compile = []
    file_path = os.path.join("%s"%args.dir, "sampled_%d.json"%args.idx)
    with open(file_path, "r") as f:
        datas = json.load(f)
    for data in datas:
        code, pred, asm, conf = data
        to_compile.append([code, pred, asm, conf])
    
    # Test
    for inp in to_compile[:10]:
        tup = compile_one(inp) 
        print("=============================================")
        if tup == None:
            print("None")
            continue
        print("Code:")
        print(tup[0])
        print("Pred:")
        print(tup[1])
        print("Asm:")
        print(tup[2])
        print("Config:")
        print(tup[4])

    print(len(to_compile))
    results = safe_run(112, compile_one, to_compile, timeout=10)
    
    print(len(results))
    all_data = []
    for data in results:
        if data == None:
            continue
        all_data.append(data)
    print(len(all_data))

    with open("compiled/compiled_%s_%d.json"%(args.dir, args.idx), "w") as f:
        json.dump(all_data, f)
        

