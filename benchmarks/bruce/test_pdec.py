import os
import json
from pdec.decompile import Decompiler

if __name__ == "__main__":
    server = "http://10.200.80.11:8000"
    model_name = "pdec-1.3b-repair"
    ngpu = 8
    decompiler = Decompiler(server, model_name, ngpu)

    fnames = []
    bpaths = []
    for fname in os.listdir("binary"):
        bpaths.append(os.path.join("binary", fname))
        fnames.append(fname.replace(".o", ""))
        if len(fnames) > 20:
            break

    N = 400
    # Repeat N
    decompiler.set_tasks(fnames, bpaths)
    decompiler.step(n_repeats = N)
    print(decompiler.calc_metrics(N))

    # Debug
    decompiler.set_tasks(fnames, bpaths)
    k = 4
    for r in range(k):
        decompiler.step(n_repeats = N // k)
    print(decompiler.calc_metrics(N))