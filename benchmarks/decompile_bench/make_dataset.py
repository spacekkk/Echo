import os
import json
import subprocess

def process_data(json_path, output_root="examples"):
    with open(json_path, "r", encoding="utf-8") as f:
        data = json.load(f)
    os.makedirs(output_root, exist_ok=True)

    idx = 0
    for item in data:
        opt = item.get("opt", "")
        func_dep = item.get("func_dep", "")
        func = item.get("func", "")
        test = item.get("test", "")
        lang = item["language"]
        assert lang in ["c", "cpp"]
        if opt != "O0":
            continue
        if "openssl" in func_dep:
            print("Omit 1 case with openssl")
            continue
        if "boost" in func_dep:
            print("Omit 1 case with boost")
            continue
        task_dir = os.path.join(output_root, f"task_{idx}")
        os.makedirs(task_dir, exist_ok=True)

        ref_path = os.path.join(task_dir, "ref." + lang)
        with open(ref_path, "w", encoding="utf-8") as f_ref:
            f_ref.write(func_dep + "\n" + func)
        
        # Compile
        bin_path = os.path.join(task_dir, "ref.o")
        cmd = ["gcc", "-O3", "-c", ref_path, "-o", bin_path]
        subprocess.run(cmd, check=True)


        main_path = os.path.join(task_dir, "test." + lang)
        with open(main_path, "w", encoding="utf-8") as f_main:
            f_main.write(test)
        idx += 1

if __name__ == "__main__":
    process_data("data.json")
