import os
from tqdm import tqdm
import argparse
import pickle
import shutil
import random
from pdec.utils import clean_asm_code, clean_c_code
import json

if __name__ == "__main__":
    input_dir = "../datasets/exebench_data/datas"
    results = []
    code_set = set()
    before = "# This is the assembly code:\n"
    mid = "\n# This is the current prediction:\n"
    after = "\n# What is the source code?\n"
    with open(os.path.join(input_dir, "data_2.pkl"), "rb") as f:
        datas = pickle.load(f)
        for data in tqdm(datas):
            code, asm, compiler, flags = data
            asm = clean_asm_code(asm)
            code = clean_c_code(code)
            pred = "None"
            if asm == None or asm in code_set:
                continue
            input_data = before + asm + mid + pred + after
            output_data = "//" + " ".join([compiler] + flags) + "\n" + code
            dict_data = {"instruction":"",
                         "input":str(input_data), 
                         "output": str(output_data),
                         "system":"",
                         }
            results.append(dict_data)
            code_set.add(asm)
    print(len(results))
    sampled_idxs = [6, 7, 8]
    for idx in sampled_idxs:
        with open("datas/sampled_%d.json"%idx, "r") as f:
            datas = json.load(f)
            for data in tqdm(datas):
                asm, code, compiler, flags, pred = data
                input_data = before + asm + mid + pred + after
                output_data = "//" + " ".join([compiler] + flags) + "\n" + code
                dict_data = {"instruction":"",
                             "input":str(input_data), 
                             "output": str(output_data),
                             "system":"",
                             }
                results.append(dict_data)

    print(len(results))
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
    output_dir = "pdec_repair"
    if os.path.exists(output_dir):
        shutil.rmtree(output_dir)
    os.makedirs(output_dir)
    random.shuffle(results)
    with open(os.path.join(output_dir, "dataset_info.json"), "w", encoding="utf-8") as f:
        json.dump(dataset_info, f, ensure_ascii=False, indent=2)
    with open(os.path.join(output_dir, "data.json"), "w", encoding="utf-8") as f:
        json.dump(results, f, ensure_ascii=False, indent=2)