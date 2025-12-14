import os
import json

EXAMPLES_DIR = "examples"
OUTPUT_JSON = "refs.json"

data = {}

for task_name in os.listdir(EXAMPLES_DIR):
    task_path = os.path.join(EXAMPLES_DIR, task_name)
    if not os.path.isdir(task_path):
        continue

    ref_c_path = os.path.join(task_path, "ref.c")
    ref_p_path = os.path.join(task_path, "ref.p")

    if not (os.path.isfile(ref_c_path) and os.path.isfile(ref_p_path)):
        continue

    with open(ref_c_path, "r", encoding="utf-8") as f:
        ref_c = f.read()

    with open(ref_p_path, "r", encoding="utf-8") as f:
        ref_p = f.read()

    data[task_name] = {
        "ref.c": ref_c,
        "ref.p": ref_p
    }

with open(OUTPUT_JSON, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=2)

print(f"Saved {len(data)} tasks to {OUTPUT_JSON}")
