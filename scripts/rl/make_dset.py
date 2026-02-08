import os
import json
import pickle
import pandas as pd
from tqdm import tqdm
from pdec.utils import *
import random

def gen_rl_dset(datas: list, split):
    idx = 0
    dset = []
    for code, asm, config in tqdm(datas):
        inp = "\n# What's the source code of the following assembly code:\n" + simplify_asm(asm)
        data = {
            "data_source": "dbench",
            "prompt": [
                {"role": "user", "content": inp}
            ],
            "reward_model": {
                "style": "rule",
                "ground_truth": asm
            },
            "extra_info": {
                'split' : split,
                'index' : idx,
                'config': config,
                'c_code': code,
            }
        }
        dset.append(data)
        idx += 1
    print("Dset size", len(dset))
    return pd.DataFrame(dset)

import pickle
from collections import defaultdict
import random
def load_data():
    # 每个 bucket 存放的是：List[data_tuple]
    # 其中 data_tuple = (code, asm, compiler, flags, strip)
    asm_buckets = defaultdict(list)
    seen_asm = set()
    
    for idx in range(6):
        fpath = "../datasets/exebench_data/datas/data_%d.pkl"%idx
        with open(fpath, "rb") as f:
            datas = pickle.load(f)
            for data in datas:
                code, asm, config = data
                if asm in seen_asm:
                    continue
                if filter_code(asm):
                    continue
                lines = asm.strip().splitlines()
                n_lines = len(lines)
                if not (1 <= n_lines <= 500):
                    continue
                seen_asm.add(asm)
                asm_buckets[n_lines].append((code, asm, config))

    # 均匀采样目标：20000 条
    total_samples = 100000
    max_line = 500
    samples_per_bucket = total_samples // max_line

    sampled = []
    for n_lines in range(1, max_line + 1):
        bucket = asm_buckets[n_lines]
        if len(bucket) <= samples_per_bucket:
            sampled.extend(bucket)
        else:
            sampled.extend(random.sample(bucket, samples_per_bucket))

    # 补齐不足的
    if len(sampled) < total_samples:
        remaining = total_samples - len(sampled)
        # 获取所有数据
        all_data = [item for bucket in asm_buckets.values() for item in bucket]
        # 去掉已经在 sampled 中的 asm
        sampled_asm_set = set([asm for _, asm, _ in sampled])
        remaining_pool = [item for item in all_data if item[1] not in sampled_asm_set]
        sampled.extend(random.sample(remaining_pool, remaining))

    print(f"Total selected: {len(sampled)}")
    return sampled


if __name__ == "__main__":
    data = load_data()
    random.shuffle(data)
    print(len(data))

    ratio = 0.995
    train_data = data[:int(len(data)*ratio)]
    val_data = data[int(len(data)*ratio):]

    train_df = gen_rl_dset(train_data, "train")
    val_df = gen_rl_dset(val_data, "val")

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
