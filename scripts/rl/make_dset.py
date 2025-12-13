import os
import json
import pandas as pd
from tqdm import tqdm
import random

before = f"# This is the assembly code:\n"
mid = "\n# This is the current prediction:\n"
after = "\n# What is the source code?\n"
def gen_rl_dset(datas: list, split):
    idx = 0
    dset = []
    for data in tqdm(datas):
        s = data["input"]
        start = s.find(before)
        end = s.find(mid)
        asm = s[start + len(before) : end]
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

def load_data(path):
    return data
    


if __name__ == "__main__":
    with open("../repair/pdec_repair/data.json", "r") as f:
        all_data = json.load(f)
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
