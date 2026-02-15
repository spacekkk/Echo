
import zstandard as zstd
from tqdm import tqdm
import json
import os
import io
import pickle
from deps import *
from datasets import load_dataset
from pdec.compiler import Compiler
from pdec.configs import Config
if __name__ == "__main__":
    dataset = load_dataset('exebench', split='test_synth')
    cc = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"], strip=False)
    datas = []
    for row in dataset:
        synth_wrapper = Wrapper(c_deps=row['synth_deps'] + '\n' + row['synth_io_pairs']['dummy_funcs'][0] + '\n' + row['func_def'],
                                func_c_signature=row['func_head_types'].replace('extern', ''), func_assembly=None,
                                cpp_wrapper=row['synth_exe_wrapper'])
        valid = False
        try:
            observed_output = synth_wrapper(exebench_dict_to_dict(row['synth_io_pairs']['input'][0]))  # Run synthetic example number 0
            valid = diff_io(observed_output=observed_output, expected_output=exebench_dict_to_dict(row['synth_io_pairs']['output'][0]))
        except:
            valid = False
        code = row['synth_deps'] + "\n" +  row['func_def'] 
        asm = cc.apply(code, config)
        if asm == None or len(asm.split("\n")) <= 2:
            valid = False
        print([len(datas), valid])
        if valid:
            row["task_name"] = "task_%d"%len(datas)
            datas.append(row)
        if len(datas) > 199:
            break
    with open("data.json", "w") as f:
        json.dump(datas, f, indent = 2)

    

