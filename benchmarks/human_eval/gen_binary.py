import os
import json
from tqdm import tqdm

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import format_c_code
from pdec.normalize import normalize_c_code

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)

    os.makedirs(".binary", exist_ok=True)
    os.makedirs(".c", exist_ok=True)

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])

    for item in tqdm(data):
        task_name = item["task_name"]
        c_path = f".c/{task_name}.c"
        o_path = f".binary/{task_name}.o"

        func_dep = item.get("func_dep", "")
        func = item.get("func", "")

        code = (func_dep + "\n" + func) if func_dep else func
        code = format_c_code(code) 
        code = normalize_c_code(code) 

        with open(c_path, "w") as f:
            f.write(code)

        asm = compiler.apply(code, config, out_path=o_path)
        if asm is None:
            raise RuntimeError(f"failed to build binary for {task_name}")