import re
from pdec.targets.x86 import X86Model
import subprocess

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

def gen_asm_sketch(code: str):
    slines = []
    for line in code.split('\n'):
        if line_is_br(line) or line_is_bblabel(line):
            slines.append(line)
    return '\n'.join(slines)

def filter_code(code: str):
    if code == None:
        return True
    else:
        if code.count('\n') <= 3:
            return True
        else:
            return len(code.split(' ')) > 16384 or len(code) > 1e6

def normalize_c_code(code: str, style='Google'):
    code = code.replace('\n\n', '\n')
    code = re.sub('/\\*.*?\\*/', '', code, flags=re.S)
    code = re.sub('//.*', '', code)
    code = re.sub('^\\s*#\\s*\\d+.*$', '', code, flags=re.MULTILINE)
    result = subprocess.run(['clang-format', f'--style={style}'],
                           input=code.encode('utf-8'),
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                           check=True)
    return result.stdout.decode('utf-8')

CONTROL_KEYWORDS = ['if', 'else', 'for', 'while', 'do', 'switch', 'case', 'break', 'continue', 'goto','return']

def gen_sketch(code: str) -> str:
    sketch_lines = []
    lines = code.splitlines()
    lines = [x for x in lines if not x.startswith('//')]
    keyword_pattern = re.compile('\\b(?:%s)\\b' % '|'.join(CONTROL_KEYWORDS))
    for line in lines:
        keywords = keyword_pattern.findall(line)
        if keywords:
            indent = ' ' * (len(line) - len(line.lstrip()))
            sketch_lines.append(f"//{indent} {' '.join(keywords)}")
    return '\n'.join(sketch_lines)