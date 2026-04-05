import json
import re


RENAME_KEYS = [
    "func_def",
    "func_head",
    "func_head_types",
    "synth_deps",
    "real_deps",
    "synth_exe_wrapper",
    "real_exe_wrapper",
]


def rename_func_in_text(text, old_name, new_name="func0"):
    if text is None or not isinstance(text, str):
        return text
    return re.sub(rf"\b{re.escape(old_name)}\s*\(", f"{new_name}(", text)


if __name__ == "__main__":
    with open("data.json", "r", encoding="utf-8") as f:
        data = json.load(f)

    new_data = []
    for item in data:
        item = dict(item)
        old_name = item.get("fname")

        if old_name:
            for key in RENAME_KEYS:
                if key in item and item[key] is not None:
                    item[key] = rename_func_in_text(item[key], old_name, "func0")

        item["fname"] = "func0"
        new_data.append(item)

    with open("data.json", "w", encoding="utf-8") as f:
        json.dump(new_data, f, indent=2, ensure_ascii=False)
