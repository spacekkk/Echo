#!/usr/bin/env python3
import os

def process_file(gen_path, props_path):
    keep_lines = []
    inside_func = False
    func_indent = None

    func_name_line = ""
    if os.path.isfile(props_path):
        with open(props_path, "r", encoding="utf-8") as f:
            first_line = f.readline().strip()
            if first_line:
                func_name_line = f'def get_fname():\n\treturn "{first_line}"\n'
        os.remove(props_path)



def clean_examples():
    base_dir = "examples"
    for root, dirs, files in os.walk(base_dir):
        if "gen.py" in files:
            gen_path = os.path.join(root, "gen.py")
            props_path = os.path.join(root, "props")
            process_file(gen_path, props_path)


if __name__ == "__main__":
    clean_examples()

