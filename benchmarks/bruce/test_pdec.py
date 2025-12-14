import os
import json
from pdec.decompile import Decompiler

if __name__ == "__main__":
    decompiler = Decompiler(1)

    fnames = []
    bpaths = []
    for fname in os.listdir("binary"):
        bpaths.append(os.path.join("binary", fname))
        fnames.append(fname.replace(".o", ""))

    # Repeat N
    decompiler.set_tasks(fnames, bpaths)
    decompiler.step(n_repeats = 10)
    print(decompiler.calc_metrics(10))

   ## Debug
   #decompiler.set_tasks(fnames, bpaths)
   #for r in range(5):
   #    decompiler.step(n_repeats = 2)
   #    print(decompiler.calc_metrics(10))
