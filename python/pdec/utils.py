import re
from pdec.targets.x86 import X86Model

x86_br_insts = X86Model().jump_instructions

def dump_asm_pair(asm, asm_pred, pred_name = ".asm_pred.s"):
    with open(".asm.s", "w") as f:
        f.write(asm)
    with open(pred_name, "w") as f:
        f.write(asm_pred)

def line_is_bblabel(line: str):
    return line.startswith(".LBB_")

def line_is_br(line: str):
    if line.startswith(".LBB_"):
        return False
    if ".LBB_" in line:
        return True
    line = line.replace("\t","")
    inst = line.split(" ")[0]
    if inst in x86_br_insts:
        return True
    return False


# Remove comments and newlines
def clean_c_code(code: str):
    code = code.replace("\n\n", "\n")
    code = re.sub(r'/\*.*?\*/', '', code, flags=re.S)
    code = re.sub(r'//.*', '', code)
    code = re.sub(r'^\s*#\s*\d+.*$', '', code, flags=re.MULTILINE)
    code = code.replace("\n\n", "\n")
    return code

# Remove newlines and too long asm
def clean_asm_code(code: str, max_line: int =1000, min_line: int =3):
    if code == None:
        return None
    code = code.replace("\n\n", "\n")
    if code.count("\n") > max_line or code.count("\n") <= min_line:
        return None
    return code

def filter_asm_code(asm :str, code: str):
    if asm == None or code == None:
        return False
    return len((asm + code).split(" ")) > 8192 or \
           len(asm + code) > 1e6
