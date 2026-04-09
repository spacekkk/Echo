import os
from datasets import load_dataset
from tqdm import tqdm

from pdec.utils import format_c_code
from pdec.normalize import normalize_c_code


if __name__ == "__main__":
    dataset_synth = load_dataset("exebench", split="test_synth")

    os.makedirs(".b", exist_ok=True)

    saved = 0
    for idx, row in enumerate(tqdm(dataset_synth)):
        func_dep = row.get("synth_deps", "") or ""
        func_def = row.get("func_def", "") or ""

        code = func_dep + func_def
        if not code.strip():
            print([idx, False, saved, "empty code"])
            continue

        try:
            code = format_c_code(code)
            code = normalize_c_code(code)
        except Exception as e:
            print([idx, False, saved])
            print(e)
            continue

        out_path = os.path.join(".b", f"task_{saved}.c")
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(code)

        saved += 1

        if saved >= 5000:
            break
