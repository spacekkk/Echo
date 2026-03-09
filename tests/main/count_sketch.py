
import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action='ignore', category=FutureWarning)
import json

import json
import time
import argparse
import subprocess
from tqdm import tqdm
import shutil
from pdec.utils import gen_sketch
from pdec.compiler import compile_codes
from pdec.configs import Config

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-f", "--file", type=str, default = ".human_eval_pdec-1.3b-sft-it_e2e_200.json")
   #parser.add_argument("-f", "--file", type=str, default = "1.json")
    args = parser.parse_args()
    print(args)

    with open(args.file, "r") as f:
        datas = json.load(f)
    
    
    config = Config(compiler = "gcc-12", flags = ["-O3"], strip = False)
    for task, records in datas.items():
        sketches = [gen_sketch(x) for x in records]
        sketches_set = set([x for x in sketches if x != None])
        counts = [sketches.count(x) for x in sketches_set]
      # if task != "task_148":
      #     continue
        asm_path = "../../benchmarks/human_eval/.binary/%s.s"%task
        with open(asm_path, "r") as f:
          asm = f.read()
        args = [(asm, x, config) for x in records]
        compiled_res = compile_codes(args, n_proc = 64)
        sk2dist = {}
        sk2dists = {}
        for idx, x in enumerate(records):
          sk = sketches[idx]
          if sk not in sk2dist:
            sk2dist[sk] = compiled_res[idx][1]
            sk2dists[sk] = [compiled_res[idx][1]]
          else:
            sk2dist[sk] = min(compiled_res[idx][1], sk2dist[sk])
            sk2dists[sk] += [compiled_res[idx][1]]

        print(task)
        print(len(sketches_set))
        data = [(sk2dist[x], sum(sk2dists[x]) / len(sk2dists[x]), y) for x, y in zip(sketches_set, counts) if y > 1]
        print(sorted(data, key=lambda x:x[1]))
      # for x in sketches:
      #     print(x)
      #     print("-----")
      # assert 0
    
