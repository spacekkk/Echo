import os
import pandas as pd
from pdec.compiler import Compiler

def gen_rl_dset(tasks: list, split):
    c = "gcc"
    flags = ["-O3"]
    cmd_str = "@".join([c] + flags)
    compiler = Compiler(compiler = "gcc", flags = ["-O3"])
    dset = []
    for idx, task in enumerate(tasks):
        c_fpath = "./examples/%s/ref.c"%task
        with open(c_fpath, "r") as f:
            code = f.read()
        asm, error = compiler.apply(code)
        if not asm:
            print(task)
            print(error)
            continue
        before = f"# This is the assembly code:\n"
        after = "\n# What is the source code?\n"
        question = before + asm + after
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
    return pd.DataFrame(dset)

if __name__ == "__main__":
    # 9:1
    ratio = 0.9
    tasks = ["task_%d"%i for i in range(163, 326)]
    train_tasks = tasks[:int(len(tasks)*ratio)]
    val_tasks = tasks[int(len(tasks)*ratio):]

    train_df = gen_rl_dset(train_tasks, "train")
    val_df = gen_rl_dset(val_tasks, "val")

    train_df.to_parquet("train.parquet")
    val_df.to_parquet("val.parquet")
