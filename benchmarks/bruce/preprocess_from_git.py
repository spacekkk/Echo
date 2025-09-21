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

    with open(gen_path, "r", encoding="utf-8") as f:
        lines = f.readlines()


    for line in lines:
        if line.strip().startswith("import ") or line.strip().startswith("from "):
            if "gen_utils" in line:
                continue
            keep_lines.append(line)
            continue

        if line.strip().startswith("def generate_example("):
            inside_func = True
            func_indent = len(line) - len(line.lstrip())
            keep_lines.append(line)
            continue

        if inside_func:
            if line.strip() == "":
                keep_lines.append(line)
                continue
            indent = len(line) - len(line.lstrip())
            if indent > func_indent:
                keep_lines.append(line)
                continue
            else:
                inside_func = False
    if func_name_line:
        keep_lines.append(func_name_line)
    keep_lines.append(
        """
def randomfloatarray(len):
    arr = []
    for i in range(len):
        arr.append(random.random() * 10.0)

    return arr


def randomintarray(len, min=0, max=10):
    arr = []
    for i in range(len):
        arr.append(random.randint(min, max))

    return arr


def randomstring(length):
    arr = []
    for i in range(length):
        arr.append(random_char())
    return ''.join(arr)

def random_char():
    alphabet = 'abcdefghijklmnopqrstuvwxyzABCDEFGHJIKLMNOPQRSTUVWXYZ '
    return alphabet[random.randint(0, len(alphabet) - 1)]
""")

    keep_lines = [x.replace("gen_utils.", "") for x in keep_lines]

    with open(gen_path, "w", encoding="utf-8") as f:
        f.writelines(keep_lines)
    

    print(f"Prccessed {gen_path}")


def clean_examples():
    base_dir = "examples"
    for root, dirs, files in os.walk(base_dir):
        if "gen.py" in files:
            gen_path = os.path.join(root, "gen.py")
            props_path = os.path.join(root, "props")
            process_file(gen_path, props_path)


if __name__ == "__main__":
    clean_examples()

