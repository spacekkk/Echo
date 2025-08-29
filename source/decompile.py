import os
import time
import tempfile
import subprocess
from utils import *
import llvmlite.binding as llvm
from lift.domain_specific.forklift.model import LiftingModel


class decompiler:
    def __init__(self):
        self.ds_model = LiftingModel() 
    
    def decompile(self, code: str):
        pred = self.ds_model.predict(code, "", nbest = 1)[0]
        print(pred)
        assert 0


    
    def ir_to_asm(self, code: str, opt_level: int = 3):
        with tempfile.NamedTemporaryFile(delete=False, suffix=".ll") as f:
            f.write(code.encode("utf-8"))
            ll_path = f.name
        asm_path = ll_path.replace(".ll", ".s")
        asm, error = None, None
        result = subprocess.run(
            ["clang", "-fno-verbose-asm", "-S", "-O%d"%opt_level, ll_path, "-o", asm_path],
            capture_output=True, text=True
        )
        if result.returncode != 0:
            error = result.stderr.strip()
        else:
            with open(asm_path, "r") as f:
                asm = f.read()
        if os.path.exists(ll_path):
            os.remove(ll_path)
        if os.path.exists(asm_path):
            os.remove(asm_path)
        return asm, error

if __name__ == "__main__":
    dec = decompiler()
    functions = get_functions("../tests/data.json")
    error_cnts = 0
    dists = []
    for idx, func in enumerate(functions):
        asm = func.asm
        predicted = dec.decompile(asm)
        predicted_asm, error = dec.ir_to_asm(func.ground_truth)

        asm = normalize_asm(asm)
        predicted_asm = normalize_asm(predicted_asm)

        if error != None:
            error_cnts += 1
            print(error)
        else:
            dists.append(lexical_difference(asm, predicted_asm))

    print("Errors %d / %d"%(error_cnts, len(functions)))
    print(dists)
    print("zeros ", len([x for x in dists if x == 0]))
    print(sum(dists) / len(dists))
    