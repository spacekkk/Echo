import os
import pickle
import multiprocessing as mp
from tqdm import tqdm


def process_file(args):
    filename, input_dir = args
    file_path = os.path.join(input_dir, filename)

    local_asm_set = set()

    if not filename.endswith(".pkl"):
        return local_asm_set

    try:
        with open(file_path, "rb") as f:
            datas = pickle.load(f)

        for data in datas:
            code, asm, config = data

            if asm is None:
                continue

            local_asm_set.add(asm)

    except Exception as e:
        print(f"Error processing {file_path}: {e}")

    return local_asm_set


def collect_all_asm(
    input_dir="../datasets/exebench_data/datas",
    output_path="exebench_asm_set.pkl",
    num_workers=None,
):
    fnames = [
        f for f in os.listdir(input_dir)
        if f.endswith(".pkl")
    ]

    if num_workers is None:
        num_workers = min(mp.cpu_count(), len(fnames))

    print(f"Found {len(fnames)} pkl files")
    print(f"Using {num_workers} processes")

    args = [(fname, input_dir) for fname in fnames]

    asm_set = set()

    with mp.Pool(processes=num_workers) as pool:
        for local_set in tqdm(
            pool.imap_unordered(process_file, args),
            total=len(args),
        ):
            asm_set.update(local_set)

    print(f"Unique asm count: {len(asm_set)}")

    with open(output_path, "wb") as f:
        pickle.dump(asm_set, f, protocol=pickle.HIGHEST_PROTOCOL)

    print(f"Saved to: {output_path}")


if __name__ == "__main__":
    collect_all_asm()