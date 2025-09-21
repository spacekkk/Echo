#!/usr/bin/env python3
import os
import importlib.util
import sys

def import_and_run(gen_path):
    """导入并运行 gen.py 中的 generate_example"""
    module_name = os.path.splitext(os.path.basename(gen_path))[0] + "_" + str(abs(hash(gen_path)))
    spec = importlib.util.spec_from_file_location(module_name, gen_path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[module_name] = module
    spec.loader.exec_module(module)

    if hasattr(module, "generate_example"):
    #   print(f"运行 {gen_path} 中的 generate_example() ...")
        try:
            result = module.generate_example()
    #       print(f"结果: {result}\n")
        except Exception as e:
            print(f"执行 {gen_path} 出错: {e}")
    else:
        print(f"{gen_path} 中没有定义 generate_example()")

def run_all_examples():
    base_dir = "examples"
    if not os.path.isdir(base_dir):
        print(f"目录 {base_dir} 不存在")
        return

    for root, dirs, files in os.walk(base_dir):
        if "gen.py" in files:
            gen_path = os.path.join(root, "gen.py")
            import_and_run(gen_path)

if __name__ == "__main__":
    run_all_examples()

