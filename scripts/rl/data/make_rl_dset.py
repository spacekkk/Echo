import os
import pandas as pd
from tqdm import tqdm
from make_sft_dset import load_data
import random

before = f"# This is the assembly code:\n"
after = "\n# What is the source code?\n"
def gen_rl_dset(datas: list, split):
    idx = 0
    dset = []
    for data in tqdm(datas):
        asm = data["input"].replace(before, "")
        asm = asm.replace(after, "")
        compiler_info = data["output"].split("\n")[0].replace("//", "")
        c = compiler_info.split(" ")[0]
        flags = compiler_info.split(" ")[1:] 
        data = {
            "data_source": "dbench",
            "prompt": [
                {"role": "user", "content": data["input"]}
            ],
            "reward_model": {
                "style": "rule",
                "ground_truth": asm
            },
            "extra_info": {
                'split': split,
                'index': idx,
                'c'    : c,
                'flags': flags,  
            }
        }
        dset.append(data)
        idx += 1
    print("Dset size", len(dset))
    return pd.DataFrame(dset)

import pickle

if __name__ == "__main__":
    all_data = load_data([os.listdir("datas")[-1]])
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
