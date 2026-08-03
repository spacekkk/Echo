import zstandard as zstd
from tqdm import tqdm
import json
import os
import re
import io
import pickle

import tempfile
import shutil

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import *
from pdec.normalize import normalize_c_code

import multiprocessing
import multiprocessing as mp
import random
import math
import time


def bad_func_def(func_def: str) -> bool:
    if not func_def:
        return True

    if re.search(r"^\s*#\s*define\b", func_def, flags=re.M):
        return True

    if re.search(r"\b(__asm__|__asm|asm)\b", func_def):
        return True

    return False


def collect_code(folder_path: str, args, real_deps: bool = False):
    workloads = [x for x in os.listdir(folder_path) if x.endswith(".jsonl.zst")]
    total = len(workloads)
    workloads_per_node = math.ceil(total / args.nodes)
    print([total, workloads_per_node])

    start = args.node_id * workloads_per_node
    end = min(start + workloads_per_node, total)
    local_workloads = workloads[start:end]

    codes = []
    for fname in tqdm(local_workloads):
        path = os.path.join(folder_path, fname)
        with open(path, "rb") as compressed_file:
            dctx = zstd.ZstdDecompressor()
            with dctx.stream_reader(compressed_file) as reader:
                text_stream = io.TextIOWrapper(reader, encoding="utf-8")
                for i, line in enumerate(text_stream):
                    record = json.loads(line)["text"]

                    func_def = record.get("func_def", "")
                    if bad_func_def(func_def):
                        continue

                    if real_deps:
                        code = record["real_deps"] + "\n// Deps end\n" + func_def
                    else:
                        code = record["angha_deps"] + "\n// Deps end\n" + func_def

                    fname = record["fname"]
                    code = re.sub(rf"\b{re.escape(fname)}\s*\(", "func0(", code)
                    codes.append(code)

    codes_grouped = []
    for idx in range(args.cpus):
        size = int(len(codes) / args.cpus)
        codes_grouped.append(codes[idx * size: (idx + 1) * size])

    # Compile one for debug
    res = compile_one(codes_grouped[0][:10])
    for tup in res:
        print("=============================================")
        print("Code:")
        print(tup[0])
        print("Asm:")
        print(tup[1])
        print("Config:")
        print(tup[2])
        
    with multiprocessing.Pool(processes=min(args.cpus, len(codes))) as pool:
        results = list(pool.imap_unordered(compile_one, codes_grouped))

    res = []
    for data in results:
        res += data
    return res


def compile_one(codes):
    res = []
    for code in tqdm(codes):
        code = format_c_code(code)
        if filter_code(code):
            continue
        try:
            c_norm = normalize_c_code(code)
        except Exception as ex:
            print(ex)
            continue
        config = Config()
        config.sample()
        cc = Compiler()
        asm = cc.apply(c_norm, config)
        if filter_code(asm):
            continue
        tmp = [c_norm, asm, config.to_str()]
        res.append(tmp)
    return res


import argparse
if __name__ == "__main__":
    mp.set_start_method("spawn", force=True)
    parser = argparse.ArgumentParser(description="Parallel workload executor per node.")
    parser.add_argument("-n", "--nodes", type=int, required=True, help="Total number of nodes")
    parser.add_argument("-c", "--cpus", type=int, required=True, help="Number of CPUs per node")
    parser.add_argument("-id", "--node_id", type=int, required=True, help="This node's ID (0-based)")
    args = parser.parse_args()

    codes1 = collect_code("exebench/train_synth_compilable", args, False)
    codes2 = collect_code("exebench/train_real_compilable", args, True)
    print(len(codes1))
    print(len(codes2))

    with open("datas/data_%d.pkl" % args.node_id, "wb") as f:
        pickle.dump(codes1 + codes2, f)