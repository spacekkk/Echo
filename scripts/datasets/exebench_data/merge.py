import os
import json
import pickle
from tqdm import tqdm

if __name__ == "__main__":
    input_dir = "datas"
    all_cnt = 0
    prior_cnt = 0
    for fname in tqdm(os.listdir(input_dir)):
        if fname.endswith(".pkl"):
            file_path = os.path.join(input_dir, fname)
            with open(file_path, "rb") as f:
                datas = pickle.load(f)
            for data in datas:
                code, asm, prior, config = data
                if prior != None:
                    prior_cnt += 1
                else:
                    assert asm != None
                all_cnt += 1
    print(all_cnt)
    print(prior_cnt)
