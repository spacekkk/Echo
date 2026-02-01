import os
import json
from pdec.decompile import Decompiler

if __name__ == "__main__":
    # rl
    servers = {
        "pdec-1.3b-sft": "http://10.200.80.13:8000",
       #"pdec-1.3b-repair": "http://10.200.80.13:8000",
        "pdec-1.3b-rl": "http://10.200.80.12:8000",
        "pdec-1.3b-sft-new": "http://10.200.80.11:8000"
    }
    model_name = "pdec-1.3b-sft"
    server = servers[model_name]
    ngpu = 8
    decompiler = Decompiler(server, model_name, ngpu)

    fnames = []
    bpaths = []
    for idx, fname in enumerate(os.listdir("binary")):
        if "task_0" not in fname:
            continue
      # if not (10 <= idx and idx <= 20):
      #   continue
        bpaths.append(os.path.join("binary", fname))
        fnames.append(fname.replace(".o", ""))

    print(len(fnames))
    decompiler.set_tasks(fnames, bpaths)

    N = 2
    r = 1
    decompiler.apply(n_repeats = N // r, n_rounds=r)
    decompiler.save()