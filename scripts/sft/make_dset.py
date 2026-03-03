import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import multiprocessing as mp
from pdec.configs import config_end_token
from pdec.utils import filter_code, simplify_asm
from pdec.normalize import normalize_code
asm_inst = "\n# What's the source code of the following assembly code:\n"

def process_file(args):
    filename, input_dir = args
    file_path = os.path.join(input_dir, filename)
    local_data = []
    local_asm_set = set()
    if not filename.endswith(".pkl"):
        return local_data
    with open(file_path, "rb") as f:
        datas = pickle.load(f)
        for data in tqdm(datas):
            code, asm, config = data
            if asm in local_asm_set:
                continue
            if filter_code(asm):
                continue
            inp = asm_inst + simplify_asm(asm)
            out = config + config_end_token + code
            if not inp:
                continue
            dict_data = {
                "instruction": "",
                "input": inp,
                "output": out,
                "system": "",
            }
            local_data.append(dict_data)
            local_asm_set.add(asm)
    return local_data


def load_data_parallel(fnames, input_dir="../datasets/exebench_data/datas", num_workers=None):
    if num_workers is None:
        num_workers = max(1, mp.cpu_count() - 1)
    print(f"Using {num_workers} processes")
    args = [(fname, input_dir) for fname in fnames]
    all_data = []
    global_asm_set = set()
    with mp.Pool(processes=num_workers) as pool:
        for result in pool.imap_unordered(process_file, args):
            for item in result:
                asm_key = item["input"]
                if asm_key in global_asm_set:
                    continue
                global_asm_set.add(asm_key)
                all_data.append(item)
    random.shuffle(all_data)
    return all_data


if __name__ == "__main__":
    input_dir = "../datasets/exebench_data/datas"
    fnames = os.listdir(input_dir)
    all_data = load_data_parallel(fnames, input_dir)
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