import os
import json
import pickle
import pandas as pd
from tqdm import tqdm
from pdec.disassembler import DisAssembler
from pdec.configs import Config
from pdec.utils import *
import random

prompt = "\n# What's the source code of the following assembly code:\n"

def gen_rl_data(source, asm, config: str, split: str):
    assert isinstance(config, str)
    inp = prompt + simplify_asm(asm)
    data = {
        "data_source": "%s"%source,
        "prompt": [
            {"role": "user", "content": inp}
        ],
        "reward_model": {
            "style": "rule",
            "ground_truth": asm
        },
        "extra_info": {
            'split': split,
            'config': config,
        }
    }
    return data

    

def make_val_data():
    benchs = ["exebench", "human_eval", "synthesis"]
    dset = []
    disasm = DisAssembler()
    config = Config(compiler = "gcc-12", flags = ["-O3"])
    for bench in benchs:
        bin_dir = "../../benchmarks/%s/.binary"%bench
        bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
        bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
        asms = [disasm.apply(x) for x in tqdm(bin_paths)]
        for asm in asms:
            dset.append(gen_rl_data(bench, asm, config.to_str(), "val"))
    print("Val Dset size", len(dset))
    return pd.DataFrame(dset)

def make_train_data(data_dir, cnt):
    dset = []
    file_paths = [os.path.join(data_dir, f) for f in os.listdir(data_dir)]
    for data_path in file_paths:
        with open(data_path, "rb") as f:
            datas = pickle.load(f)
        for data in tqdm(datas):
            code, asm, config = data
            dset.append(gen_rl_data("dbench", asm, config, "train"))
        break
    random.shuffle(dset)
    dset = dset[:cnt]
    print("Train Dset size", len(dset))
    return pd.DataFrame(dset)




if __name__ == "__main__":
    val_df = make_val_data()
    train_df = make_train_data("../datasets/exebench_data/datas/", 100000)

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
