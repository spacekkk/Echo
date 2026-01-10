import os
import json
import pickle
import pandas as pd
from tqdm import tqdm
from pdec.utils import filter_asm_code
from pdec.utils import clean_asm_code, clean_c_code
import random

def gen_rl_dset(datas: list, split):
    idx = 0
    dset = []
    for asm in tqdm(datas):
        inp = "# What's the source code of the following assembly code:\n" + asm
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
                'split': split,
                'index': idx,
            }
        }
        dset.append(data)
        idx += 1
    print("Dset size", len(dset))
    return pd.DataFrame(dset)

def load_data():
    all_data = []
    code_set = set()
    fpath = "../datasets/exebench_data/datas/data_1.pkl"
    with open(fpath, "rb") as f:
        datas = pickle.load(f)
        for data in datas:
            code, asm, compiler, flags, strip = data
            asm = clean_asm_code(asm)
            if asm == None or asm in code_set:
                continue
            # Filter out too long
            if filter_asm_code(asm, code):
                continue
            all_data.append(asm)
    return all_data
    


if __name__ == "__main__":
    all_data = load_data()
    random.shuffle(all_data)
    data = all_data[:200000]
    print(len(data))

    # 1/ 1000 
    ratio = 0.999
    train_data = data[:int(len(data)*ratio)]
    val_data = data[int(len(data)*ratio):]

    train_df = gen_rl_dset(train_data, "train")
    val_df = gen_rl_dset(val_data, "val")

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
