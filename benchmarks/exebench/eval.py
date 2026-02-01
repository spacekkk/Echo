import os
import json
import subprocess
from tqdm import tqdm
from pdec.disassembler import DisAssembler 
from pdec.compiler import Compiler 
from pdec.metric import edit_dist
from deps import *
import difflib

need_deps = False
gcc = "../../scripts/cc/gcc/12/bin/gcc"

disasm = DisAssembler() 
cc = Compiler(compiler = gcc, flags = ["-O3"], strip = False) 

if __name__ == "__main__":
    with open("data.json", "r") as f:
        data = json.load(f)
    valid_tasks = []
    dists = []
    matches = []
    for row in data:
        task_name = row["task_name"]
        c_path = f".decompiled/{task_name}.c"
        func_dep = row["synth_deps"]
        bin_path = f".binary/{task_name}.o"

        gt_asm = disasm.apply(bin_path)
        with open(c_path, "r") as f:
            pred = f.read()
        asm, _ = cc.apply(pred) 
        dist = edit_dist(gt_asm, asm)
        dists.append(dist)
        if dist == 0:
            valid_tasks.append(task_name)
            continue

        if need_deps:
            synth_wrapper = Wrapper(c_deps=row['synth_deps'] + '\n' + row['synth_io_pairs']['dummy_funcs'][0] + '\n' + pred,
                                func_c_signature=row['func_head_types'].replace('extern', ''), func_assembly=None,
                                cpp_wrapper=row['synth_exe_wrapper'])
        else:
            synth_wrapper = Wrapper(c_deps=pred + "\n" + row['synth_io_pairs']['dummy_funcs'][0] ,
                                func_c_signature=row['func_head_types'].replace('extern', ''), func_assembly=None,
                                cpp_wrapper=row['synth_exe_wrapper'])
        valid = False
        try:
            observed_output = synth_wrapper(exebench_dict_to_dict(row['synth_io_pairs']['input'][0]))  # Run synthetic example number 0
            valid = diff_io(observed_output=observed_output, expected_output=exebench_dict_to_dict(row['synth_io_pairs']['output'][0]))
        except Exception as ex:
            print(ex)
            valid = False
        if valid:
            valid_tasks.append(task_name)
        print([task_name, dist, valid])

    print("exe ratio    : %.4f" % (len(valid_tasks) / len(data)))
    print("match ratio  : %.4f" % (len(matches) / len(data)))
    print("avg dist     : %.4f" % (sum(dists) / len(dists)))