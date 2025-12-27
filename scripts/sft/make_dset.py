import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import re
from pdec.utils import clean_asm_code, clean_c_code

def load_data(fnames: list, input_dir = "../datasets/exebench_data/datas"):
    before = f"# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    n_omits = 0
    omit1 = 0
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
                        n_omits += 1
                        continue
                    # Filter out too long
                    if len((asm + code).split(" ")) > 8192 or len(asm + code) > 1e6:
                        omit1 += 1
                        print(len(asm + code))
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
    print("Too long omit ", omit1)
    return all_data

if __name__ == "__main__":
    all_data = load_data(os.listdir("../datasets/exebench_data/datas")[:1])[:10000]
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