import os
import pandas as pd
from tqdm import tqdm
from pdec.compiler import Compiler

def gen_rl_dset(datas: list, split):
    c = "gcc"
    dset = []
    before = f"# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    idx = 0
    omits = 0
    for data in tqdm(datas):
        code = data[0]
        asm = {}
        asm["O3"] = data[1] 
        asm["O0"] = data[2] 
        asm["O1"] = data[3] 
        asm["O2"] = data[4] 
        for opt in ["O3", "O0", "O1", "O2"]:
            flags = ["-%s"%opt]
            cmd_str = "@".join([c] + flags)
            if asm[opt] == None or asm[opt].count("\n") > 50:
                # Too large
                omits += 1
                continue
            question = before + asm[opt] + after
            data = {
                "data_source": "dbench",
                "prompt": [
                    {"role": "user", "content": question}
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
                    'code': code,
                }
            }
            dset.append(data)
            idx += 1
    print("Dset size %d, omitted %d"%(len(dset), omits))
    return pd.DataFrame(dset)

import pickle

if __name__ == "__main__":
    # 9:1
    ratio = 0.9
    with open("data.pkl", "rb") as f:
        data = pickle.load(f)
    data = data[:int(len(data) * 0.1)]
    train_data = data[:int(len(data)*ratio)]
    val_data = data[int(len(data)*ratio):]

    train_df = gen_rl_dset(train_data, "train")
    val_df = gen_rl_dset(val_data, "val")

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
