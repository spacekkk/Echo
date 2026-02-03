import re
import subprocess
import editdistance
import difflib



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

def simplify_asm(asm : str):
    asm = asm.replace("\t", " ")
    asm = asm.replace("%", "")
    asm = asm.replace(", ", ",")
    asm = asm.replace(".LBB_", "L")
    return asm

def gen_diff(truth:str, wrong:str):
    res = "".join(difflib.unified_diff(
                 wrong.splitlines(keepends=True),
                 truth.splitlines(keepends=True),
                 fromfile="pred.asm",
                 tofile="truth.asm"
                ))
    return res

def edit_dist(ground_truth, pred):
    if ground_truth == None or pred == None:
        return 1
    ed = editdistance.eval(ground_truth, pred)
    normalized = ed / (max(len(ground_truth), len(pred)) + 1)
    return normalized