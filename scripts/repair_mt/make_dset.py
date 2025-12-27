import os
import json
import pandas as pd
from tqdm import tqdm
from pdec.utils import clean_asm_code, clean_c_code
import pickle
import random

before = f"# This is the assembly code:\n"
after = "\n# What is the source code?\n"
def gen_rl_dset(datas: list, split):
    dset = []
    for idx, data in tqdm(enumerate(datas)):
        s = data["input"]
        asm = s[s.find(before) + len(before) : s.find(after)]
        compiler_info = data["output"].split("\n")[0].replace("//", "")
        data = {
            "data_source"   : "pdec_data",
            "prompt": [
                {"role": "user", "content": data["input"]}
            ],
            "ability": "code",
            "reward_model": {
                "style": "rule",
                "ground_truth": asm
            },
            "extra_info": {
                'split'     : split,
                "index"     : idx,
                "compiler"  : compiler_info.split(" ")[0],
                "flags"     : compiler_info.split(" ")[1:],
                "interaction_kwargs": {
                    "name"              : "pdec",
                    "query"             : data["input"],
                    "ground_truth"      : asm,
                    "compiler"          : compiler_info.split(" ")[0],
                    "flags"             : compiler_info.split(" ")[1:],
                }
            }
        }
        dset.append(data)
    print("Dset size", len(dset))
    return pd.DataFrame(dset)

def load_data(fnames: list, input_dir: str):
    all_data = []
    code_set = set()
    for filename in tqdm(fnames):
        if filename.endswith(".pkl"):
            file_path = os.path.join(input_dir, filename)
            with open(file_path, "rb") as f:
                datas = pickle.load(f)
                for data in datas:
                    code, asm, compiler, flags = data
                    asm = clean_asm_code(asm)
                    code = clean_c_code(code)
                    if asm == None or asm in code_set:
                        continue
                    input_data = before + asm + after
                    output_data = "//" + " ".join([compiler] + flags) + "\n" + code
                    dict_data = {"instruction":"",
                                 "input":str(input_data), 
                                 "output": str(output_data),
                                 "system":"",
                                 }
                    all_data.append(dict_data)
                    code_set.add(asm)
                    assert dict_data["input"] != ""
    return all_data

if __name__ == "__main__":
    dir = "../datasets/exebench_data/datas"
    all_data = load_data(["data_4.pkl"], dir)
    print(len(all_data))
    random.shuffle(all_data)
    data = all_data[:800]
    print(len(data))

    # 1/ 1000 
    ratio = 0.9
    train_data = data[:int(len(data)*ratio)]
    val_data = data[int(len(data)*ratio):]

    train_df = gen_rl_dset(train_data, "train")
    val_df = gen_rl_dset(val_data, "val")

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
