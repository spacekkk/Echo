import os
from datasets import load_dataset
from tqdm import tqdm

from pdec.utils import format_c_code
from pdec.normalize import normalize_c_code
from pdec.compiler import Compiler
from pdec.configs import Config

if __name__ == "__main__":
    dataset_synth = load_dataset("exebench", split="test_synth")

    os.makedirs(".b", exist_ok=True)


    saved = 0
    skipped = 0
    for idx, row in enumerate(tqdm(dataset_synth)):
        func_dep = row.get("synth_deps", "") or ""
        func_def = row.get("func_def", "") or ""
        compiler = Compiler()
        config = Config(compiler = "gcc-12", flags = ["-O3"])

        code = func_dep + func_def
        if "jordi_armengol_estape" in code or \
                " <openssl" in code or "<sqlite" in code \
                 or " <GL/" in code or" <X11/" in code\
                 or idx in [1486]:
            skipped += 1
            continue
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
        asm = compiler.apply(code, config)
        if asm == None:
            print(idx)
            print(code)
            skipped += 1
            continue

        out_path = os.path.join(".b", f"task_{saved}.c")
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(code)

        saved += 1

        if saved >= 5000:
            break
    print(skipped)
