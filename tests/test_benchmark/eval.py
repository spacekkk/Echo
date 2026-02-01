import os
import json
import subprocess
from tqdm import tqdm

gcc = "../../scripts/cc/gcc/12/bin/gcc"
rec_path = "rl/records.json"
rec_path = "sft/records.json"
#rec_path = ".tmp/records.json"


m = 200
n = 10

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)
    tasks = []
    for item in data:
        opt = item.get("opt", "")
        lang = item["language"]
        assert lang in ["c", "cpp"]
        if lang != "c" or opt != "O0":
            continue
        tasks.append(item)

    name2item = {}
    for idx, item in enumerate(tasks):
        fname = f"task_{idx}"
        name2item[fname] = item

    with open(rec_path, "r") as f:
        infos = json.load(f)

    os.makedirs("eval_pdec", exist_ok=True)

    valid_tasks = []
    dists = []
    matches = []
    for info in tqdm(infos):
        task_name = info["task_name"]
        item = name2item[task_name]
        code = item["func"]
        test = item["test"]
        func_dep = item.get("func_dep", "")

        pred = None
        if n == 1:
            records_ = info["raw_records"][:m]
            records =[]
            for code in records_:
                code = code.replace(" -DNDEBUG", "")
                code = code.replace(" -fomit-frame-pointer", "")
                code = code.replace("// Strip :False", "// Strip :True")
                rec = None
                for tup in info["records"]:
                    if tup[1] == code:
                        rec = tup
                        break 
                if rec == None:
                    continue
                assert rec != None
                records.append(rec)
        else:
            assert n == 10
            records = [x for x in info["records"] if x[0] < m]

        best_dist = 1
        for tup in records:
            dist = tup[-1]
            idx = tup[0]
            if dist < best_dist:
                pred = tup[1]
                best_dist = dist

        dists.append(best_dist)
        if best_dist == 0:
            matches.append(task_name)

        if pred is None:
            print(f"[Warning] No valid pred for {task_name}")
            continue

        pred_path = f"eval_pdec/{task_name}_pred.c"
        exe_path = f"eval_pdec/{task_name}"

        # Write predicted code + test case
        with open(pred_path, "w") as f:
            f.write(pred + "\n" + test)

        valid = True
        if best_dist != 0:
            try:
                subprocess.run(
                    [gcc, "-O3", pred_path, "-o", exe_path],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL
                )
            except Exception as ex:
                valid = False

            if valid:
                try:
                    subprocess.run([exe_path], check=True, timeout=10)
                except Exception as ex:
                    print(f"[Runtime Error] {task_name}: {ex}")
                    valid = False

        if valid:
            valid_tasks.append(task_name)

        print([task_name, best_dist, valid])

    print("exe ratio    : %.4f" % (len(valid_tasks) / len(infos)))
    print("match ratio  : %.4f" % (len(matches) / len(infos)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists)))