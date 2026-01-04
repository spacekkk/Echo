import os
import json
from tqdm import tqdm


if __name__ == "__main__":
    dir_path = "../compiled_datas"
    res = []
    for fname in tqdm(os.listdir(dir_path)):
        path = os.path.join(dir_path, fname)
        with open(path, "r") as f:
            tup_list = json.load(f)
            res += tup_list 
    print("Loaded, total : ", len(res))
    with open(dir_path + "/merged.json", "w") as f:
        json.dump(res, f)