import os
from tqdm import tqdm
import argparse
import pickle
from pdec.utils import *
from pdec.model import PDecModel
import json


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Sample repair data.")
    parser.add_argument("-i", "--idx", type=int, required=True, help="current node index")
    parser.add_argument("-n", "--nodes", type=int, required=True, help="total number of nodes")
    args = parser.parse_args()

    assert 0 <= args.idx < args.nodes, "idx must be in [0, nodes)"

    input_dir = "../../datasets/exebench_data/datas"

    all_files = sorted([
        os.path.join(input_dir, x)
        for x in os.listdir(input_dir)
        if x.endswith(".pkl")
    ])

    print("Total pkl files:", len(all_files))

    # 先把所有数据都读进来
    all_datas = []
    code_set = set()

    for file_path in tqdm(all_files, desc="Loading all pkl files"):
        with open(file_path, "rb") as f:
            datas = pickle.load(f)

        for data in datas:
            _, code, asm, config = data

            if asm in code_set:
                continue
            code_set.add(asm)

            if filter_code(asm):
                continue

            all_datas.append((code, asm, config))

    print("Total valid unique data:", len(all_datas))

    local_datas = [x for j, x in enumerate(all_datas) if j % args.nodes == args.idx]

    print(f"Node {args.idx}/{args.nodes} gets {len(local_datas)} samples")

    name = "pdec-norm-rep"
    model = PDecModel(None, name, 8)

    results = []
    N = 2000
    num_chunks = (len(local_datas) + N - 1) // N

    for i in range(num_chunks):
        print("------ chunk %d / %d ------" % (i, num_chunks))
        datas = local_datas[i * N: (i + 1) * N]
        prompts = [model.gen_prompt(x[1], None) for x in datas]
        results += model.predict(prompts)

    to_save = []
    for pred, tup in zip(results, local_datas):
        code, asm, conf = tup
        to_save.append((code, pred, asm, conf))

    os.makedirs("datas", exist_ok=True)
    with open("datas/sampled_%d.json" % args.idx, "w") as f:
        json.dump(to_save, f, indent=2)

    print("Saved to", "datas/sampled_%d.json" % args.idx)