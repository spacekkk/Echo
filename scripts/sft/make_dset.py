import os
import json
import pickle
from tqdm import tqdm
import shutil
import random
import multiprocessing as mp
from multiprocessing import Pool, cpu_count
from pdec.configs import config_end_token
from pdec.utils import filter_code, simplify_asm, gen_sketch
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
            unknown = random.choice([True, False])
            sketch = gen_sketch(code, unknown)
            inp = asm_inst + sketch + simplify_asm(asm)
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
    return all_data

def process_generated(args):
    data_path = args
    results = []
    print(data_path)
    with open(data_path, "r") as f:
        datas = json.load(f)
    for data in tqdm(datas):
        code, pred, asm, pred_asm, config, dist = data
        if dist < 0.01:
            continue
        pred_lines = pred.split("\n")
        pred_lines = [x for x in pred_lines if not x.startswith("// ")]
        pred = "\n".join(pred_lines)
        assert config_end_token not in pred
        unknown = random.choice([True, False])
        sketch = gen_sketch(pred, unknown)
        inp = asm_inst + sketch + simplify_asm(pred_asm)
        out = config + config_end_token + pred
        if not inp:
            continue
        dict_data = {
            "instruction": "",
            "input": inp,
            "output": out,
            "system": "",
        }
        results.append(dict_data)
    return results


if __name__ == "__main__":
    data_dir = "../repair/sample/compiled"
    input_dir = "../datasets/exebench_data/datas"
    file_paths = [os.path.join(data_dir, f) for f in os.listdir(data_dir)]
    num_workers = min(cpu_count(), len(file_paths))
    with Pool(num_workers) as pool:
        all_results = list(pool.imap(process_generated, file_paths))
    # flatten
    results = []
    for r in all_results:
        results.extend(r)
    print(len(results))
    
    fnames = os.listdir(input_dir)
    all_data = load_data_parallel(fnames, input_dir)
    all_data = all_data + results
    random.shuffle(all_data)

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