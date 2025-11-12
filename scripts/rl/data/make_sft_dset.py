import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import re

def load_data(fnames: list, input_dir = "datas"):
    before = f"# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    n_omits = 0
    all_data = []
    code_set = set()
    for filename in tqdm(fnames):
        if filename.endswith(".pkl"):
            file_path = os.path.join(input_dir, filename)
            with open(file_path, "rb") as f:
                datas = pickle.load(f)
                for data in datas:
                    code, asm, compiler, flags = data
                    asm = asm.replace("\n\n", "\n")
                    code = code.replace("\n\n", "\n")
                    if asm.count("\n") > 1000 or \
                       asm.count("\n") <= 2 or \
                       asm in code_set:
                        n_omits += 1
                        continue
                    input_data = before + asm + after

                    code = re.sub(r'/\*.*?\*/', '', code, flags=re.S)
                    code = re.sub(r'//.*', '', code)
                    code = re.sub(r'^\s*#\s*\d+.*$', '', code, flags=re.MULTILINE)
                    code = code.replace("\n\n", "\n")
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
    # Leaving 1 for rl
    
    all_data = load_data(os.listdir("datas")[:4] + os.listdir("datas")[10:])
    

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