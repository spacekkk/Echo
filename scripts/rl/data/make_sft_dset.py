import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import re

if __name__ == "__main__":
    input_dir = "datas"
    output_dir = "pdec_sft"
    if os.path.exists(output_dir):
        shutil.rmtree(output_dir)
    os.makedirs(output_dir)
    output_file = "sft_data.json"
    before = f"# This is the assembly code:\n"
    after = "\n# What is the source code?\n"
    n_omits = 0
    fnames = []
    all_data = []
    code_set = set()
    for filename in tqdm(os.listdir(input_dir)[:2]):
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
                       code in code_set:
                        n_omits += 1
                        continue
                    code = re.sub(r'/\*.*?\*/', '', code, flags=re.S)
                    code = re.sub(r'//.*', '', code)
                    code = re.sub(r'^\s*#\s*\d+.*$', '', code, flags=re.MULTILINE)
                    code = code.replace("\n\n", "\n")
                    input_data = before + asm + after
                    output_data = "<FLAG_S>" + " ".join([compiler] + flags) + "<FLAG_E>\n" + \
                                  "<CODE_S>\n" + code + "\n<CODE_E>"
                    dict_data = {"instruction":str(input_data),
                                 "input":"", 
                                 "output": str(output_data),
                                 }
                    all_data.append(dict_data)
                    code_set.add(code)

    print(len(all_data))
    print("Omitted ", n_omits)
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
    with open(os.path.join(output_dir, "dataset_info.json"), "w", encoding="utf-8") as f:
        json.dump(dataset_info, f, ensure_ascii=False, indent=2)
    with open(os.path.join(output_dir, "data.json"), "w", encoding="utf-8") as f:
        json.dump(all_data, f, ensure_ascii=False, indent=2)