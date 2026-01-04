import os
from tqdm import tqdm
import argparse
import pickle
import shutil
import random
from pdec.utils import filter_asm_code
from pdec.utils import clean_asm_code, clean_c_code
from pdec.fixer.edits import get_asm_edits
import json
import random

def make_ori(result, code_set):
    input_dir = "../datasets/exebench_data/datas"
    before = "# What's the source code of the following assembly code:\n"
    idxs = [0, 1, 2, 3]
    for idx in idxs:
        with open(os.path.join(input_dir, "data_%d.pkl"%idx), "rb") as f:
            datas = pickle.load(f)
            for data in tqdm(datas):
                code, asm, compiler, flags = data
                asm = clean_asm_code(asm)
                code = clean_c_code(code)
                if filter_asm_code(asm, code):
                    continue 
                pred = "None"
                if asm == None or asm in code_set:
                    continue
                input_data = before + asm
                output_data = "//" + " ".join([compiler] + flags) + "\n" + code
                dict_data = {"instruction":"",
                             "input":str(input_data), 
                             "output": str(output_data),
                             "system":"",
                             }
                results.append(dict_data)
                code_set.add(asm)

def make_repair(result, code_set):
    before = "# What's the refined source code of the following code:\n"
    mid = "\n# It has the following error:\n"
    with open("compiled_datas/merged.json", "r") as f:
        datas = json.load(f)
        for data in tqdm(datas):
            code, compiler, flags, pred, gt_asm, pred_asm, error = data
            if gt_asm != None and pred_asm != None:
                error = "Asm mismatch.\n" + get_asm_edits(gt_asm, pred_asm) 
            input_data = before + pred + mid + error
            output_data = "//" + " ".join([compiler] + flags) + "\n" + code
            dict_data = {"instruction":"",
                         "input":str(input_data), 
                         "output": str(output_data),
                         "system":"",
                         }
            results.append(dict_data)


if __name__ == "__main__":
    results = []
    code_set = set()
    make_repair(results, code_set)
    make_ori(results, code_set)
    random.shuffle(results)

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