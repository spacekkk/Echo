import os
from tqdm import tqdm
import argparse
from pdec.decompile import Decompiler
import pickle
from pdec.utils import clean_asm_code, clean_c_code
import json

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Sample repair data.")
    parser.add_argument("-i", "--idx", type = int, required = True)
    args = parser.parse_args()
    input_dir = "../datasets/exebench_data/datas"
    fname = os.listdir(input_dir)[args.idx]
    n_omits = 0
    all_data = []
    code_set = set()
    assert fname.endswith(".pkl")
    file_path = os.path.join(input_dir, fname)
    data_map = {}
    codes = []
    with open(file_path, "rb") as f:
        datas = pickle.load(f)
        for data in tqdm(datas):
            code, asm, compiler, flags = data
            asm = clean_asm_code(asm)
            code = clean_c_code(code)
            if asm == None or asm in code_set:
                n_omits += 1
                continue
            data_map[asm] = (code, compiler, flags)
            codes.append(asm)
    decompiler = Decompiler(rounds = 1, repeat_n = 1, n_gpus = 8)
    print(len(codes))
    print(args)
    results = []
    for i in range(len(codes) // 1000):
        print("i    :", i)
        results += decompiler.predict_codes(codes[i * 1000:(i + 1) * 1000])
    to_save = []
    for asm, _, pred in tqdm(results):
        code, compiler, flags = data_map[asm]
        to_save.append((asm, code, compiler, flags, pred))
    with open("datas/sampled_%d.json"%args.idx, "w") as f:
        json.dump(to_save, f, indent = 2)


