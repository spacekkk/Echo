import os
import json
import subprocess
import tempfile

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs("binary", exist_ok=True)
    os.makedirs("c", exist_ok=True)

    for fname in data.keys():
        c = data[fname]["ref.c"]
        c_path = f"c/{fname}.c"
        with open(c_path, "w") as f:
            f.write(c)
        subprocess.run(["gcc", "-O3", "-c", c_path, "-o", f"binary/{fname}.o"], check=True)

    idx = 0
    for item in data:
        opt = item.get("opt", "")
        func_dep = item.get("func_dep", "")
        func = item.get("func", "")
        test = item.get("test", "")
        lang = item["language"]
        assert lang in ["c", "cpp"]
        if lang != "c":
            continue
        if opt != "O0":
            continue
        with open(c_path, "w") as f:
            f.write(c)
        task_dir = os.path.join(output_root, f"task_{idx}")
        os.makedirs(task_dir, exist_ok=True)

        ref_path = os.path.join(task_dir, "ref." + lang)
        with open(ref_path, "w", encoding="utf-8") as f_ref:
            f_ref.write(func_dep + "\n" + func)

        main_path = os.path.join(task_dir, "test." + lang)
        with open(main_path, "w", encoding="utf-8") as f_main:
            f_main.write(test)
        idx += 1