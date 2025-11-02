import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import re

if __name__ == "__main__":
    input_dir = "datas"
    output_dir = "pdec_sft-1"
    if os.path.exists(output_dir):
        shutil.rmtree(output_dir)
    os.makedirs(output_dir)
    output_file = "sft_data.json"
    before = f"# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    n_omits = 0
    fnames = []
    all_data = []
    for filename in tqdm(os.listdir(input_dir)):
        if filename.endswith(".pkl"):
            file_path = os.path.join(input_dir, filename)
            with open(file_path, "rb") as f:
                datas = pickle.load(f)
                for data in datas:
                    code, asm, compiler, flags = data
                    if asm.count("\n") > 1000:
                        n_omits += 1
                        continue
                    code = re.sub(r'/\*.*?\*/', '', code, flags=re.S)
                    code = re.sub(r'//.*', '', code)
                    input_data = before + asm + after
                    output_data = "</flag>" + " ".join([compiler] + flags) + "</flag>" \
                                  "</code>" + code + "</code>"
                    dict_data = {"instruction":"",
                                 "input": input_data, 
                                 "output": output_data,
                                 }
                    all_data.append(dict_data)

    random.shuffle(all_data)
    print(len(all_data))
    all_data = all_data[:int(0.1*len(all_data))]
    print("Omitted ", n_omits)
    dataset_info = {"pdec": {"file_name": "data.json"}}
    with open(os.path.join(output_dir, "dataset_info.json"), "w", encoding="utf-8") as f:
        json.dump(dataset_info, f, ensure_ascii=False, indent=2)
    with open(os.path.join(output_dir, "data.json"), "w", encoding="utf-8") as f:
        json.dump(all_data, f, ensure_ascii=False, indent=2)