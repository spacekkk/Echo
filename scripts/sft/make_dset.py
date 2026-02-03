import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import re
from pdec.configs import config_end_token
from pdec.utils import filter_code, simplify_asm

def load_data(fnames: list, input_dir = "../datasets/exebench_data/datas"):
    asm_inst= "\n# What's the source code of the following assembly code:\n"
    all_data = []
    code_set = set()
    for filename in tqdm(fnames):
        if filename.endswith(".pkl"):
            file_path = os.path.join(input_dir, filename)
            with open(file_path, "rb") as f:
                datas = pickle.load(f)
                print(len(datas))
                for data in datas:
                    code, asm, config = data
                    if asm in code_set:
                        continue
                    if filter_code(asm):
                        continue
                    inp = asm_inst + simplify_asm(asm)
                    out = config + config_end_token + code
                    dict_data = {"instruction":"",
                                 "input":inp, 
                                 "output": out,
                                 "system":"",
                                 }
                    all_data.append(dict_data)
                    code_set.add(asm)
                    assert dict_data["input"] != ""
    random.shuffle(all_data)
    return all_data

if __name__ == "__main__":
    all_data = load_data(os.listdir("../datasets/exebench_data/datas"))
    print(len(all_data))
    dataset_info = {
                    "pdec": {
                        "file_name": "data.json",
                        "columns": {
                            "prompt": "instruction",
                            "query": "input",
                            "response": "output",
                        }
                    }
                }  
    output_dir = "pdec_sft"
    if os.path.exists(output_dir):
        shutil.rmtree(output_dir)
    os.makedirs(output_dir)
    with open(os.path.join(output_dir, "dataset_info.json"), "w", encoding="utf-8") as f:
        json.dump(dataset_info, f, ensure_ascii=False, indent=2)
    with open(os.path.join(output_dir, "data.json"), "w", encoding="utf-8") as f:
        json.dump(all_data, f, ensure_ascii=False, indent=2)