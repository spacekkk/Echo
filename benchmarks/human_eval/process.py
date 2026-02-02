import os
import json
from tqdm import tqdm

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)
    new_data = []
    tasks = []
    for item in data:
        opt = item.get("opt", "")
        lang = item["language"]
        assert lang in ["c", "cpp"]
        if lang != "c" or opt != "O0":
            continue
        tasks.append(item)
    for idx, item in tqdm(enumerate(tasks)):
        fname = "task_%d"%idx
        item["task_name"] = fname
        new_data.append(item)
    with open("data.json", "w") as f:
        json.dump(new_data, f, indent = 2)