import re
import subprocess
import editdistance
import difflib
import time
import random
from multiprocessing import get_context, current_process
from typing import Any, Callable, Iterable, List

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
  # code = re.sub('//.*', '', code)
    code = re.sub('^\\s*#\\s*\\d+.*$', '', code, flags=re.MULTILINE)
    result = subprocess.run(['clang-format', f'--style={style}'],
                           input=code.encode('utf-8'),
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                           check=True)
    return result.stdout.decode('utf-8')


CONTROL_WORDS = [
    'if', 'else', 'for', 'while', 'do',
    'switch', 'case', 'break', 'continue',
    'goto', 'return'
]

WORD_RE = r'\b(?:' + '|'.join(CONTROL_WORDS) + r')\b'
KEYWORD_RE = re.compile(WORD_RE)

STRING_RE = re.compile(
    r'"(?:\\.|[^"\\])*"'     # "..."
    r"|\'(?:\\.|[^\'\\])*\'"  # '...'
)


#sketch_prefix = '<Sketch Start>'
#sketch_post = "<Sketch End>\n"
sketch_prefix = "Sketch:"
sketch_post = "End of sketch.\n"
def gen_sketch(code: str, unknown: bool = False) -> str:
    if unknown:
        return sketch_prefix + "<unknown>" + sketch_post 
    if code == None:
        return None
    sketch_lines = []
    for line in code.splitlines():
        if line.startswith('//'):
            continue
        clean = STRING_RE.sub('""', line)
        keywords = KEYWORD_RE.findall(clean)
        if not keywords:
            continue
        indent = ' ' * (len(line) - len(line.lstrip()))
        sketch_lines.append(f"{indent} {' '.join(keywords)}")
    return sketch_prefix + "\n" + '\n'.join(sketch_lines) + "\n" + sketch_post 

def shuffle_asm(asm: str):
    sec_tag = "\nDATA SECTION:\n"
    text, data = asm.split(sec_tag)
    bb2lines = {}
    prefix = []
    cur_bb = None
    for line in text.split("\n"):
        if line.startswith(".LBB_"):
            cur_bb = line
            bb2lines[cur_bb] = []
        if cur_bb != None:
            bb2lines[cur_bb].append(line)
        if len(bb2lines) == 0:
            prefix.append(line)
    bb_names = list(bb2lines.keys())
    random.shuffle(bb_names)
    new_lines = prefix
    for name in bb_names:
        new_lines += bb2lines[name]
    return "\n".join(new_lines) + sec_tag + data


def simplify_asm(asm : str):
    sec_tag = "\nDATA SECTION:\n"
    text, data = asm.split(sec_tag)
    asm = text.replace("\t", " ")
    asm = asm.replace("%", "")
    asm = asm.replace(", ", ",")
    asm = asm.replace(".LBB_", "L")
    return asm + sec_tag + data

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

x86_br_insts = {
    'jmp',      # unconditional jump
    'call',     # call subroutine
    'ret',      # return
    'retq',      # return
    # conditionals (equal / not equal)
    'je', 'jz',         # jump if equal / zero
    'jne', 'jnz',       # jump if not equal / not zero
    # unsigned comparisons
    'ja', 'jnbe',       # jump if above (CF=0 and ZF=0)
    'jae', 'jnb',       # jump if above or equal (CF=0)
    'jb', 'jnae',       # jump if below (CF=1)
    'jbe', 'jna',       # jump if below or equal (CF=1 or ZF=1)
    # signed comparisons
    'jg', 'jnle',       # jump if greater (ZF=0 and SF=OF)
    'jge', 'jnl',       # jump if greater or equal (SF=OF)
    'jl', 'jnge',       # jump if less (SF≠OF)
    'jle', 'jng',       # jump if less or equal (ZF=1 or SF≠OF)
    # flags
    'jc', 'jnc',        # carry flag
    'jo', 'jno',        # overflow flag
    'js', 'jns',        # sign flag
    'jp', 'jpe',        # parity even
    'jnp', 'jpo',       # parity odd
    # loop and counter based
    'loop', 'loope', 'loopz', 'loopne', 'loopnz',
    'jcxz', 'jecxz', 'jrcxz',
}

def line_is_bblabel(line: str):
    return line.startswith("L")

def line_is_br(line: str):
    if line.startswith("L"):
        return False
    if "L" in line:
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

## ---------------------------- Multi proccessing --------------------------
import time
import multiprocessing as mp
from multiprocessing import get_context, current_process
from typing import Any, Callable, List


def safe_run(
    n_parallel: int,
    run_func: Callable[[Any], Any],
    args: List[Any],
    timeout: int = 120,
    ctx: str = "fork",
):
    """
    Run run_func over args in parallel with per-task timeout.
    Order of results is preserved.
    """

    if not args:
        return []

    mp_ctx = mp.get_context(ctx)
    total = len(args)
    results = [None] * total

    st = time.time()
    finished = 0
    killed_cnt = 0

    with mp_ctx.Pool(processes=n_parallel) as pool:
        # 保序：记录 index
        async_results = [
            (idx, pool.apply_async(run_func, (arg,)))
            for idx, arg in enumerate(args)
        ]

        for idx, async_res in async_results:
            try:
                results[idx] = async_res.get(timeout=timeout)
            except mp.TimeoutError:
                killed_cnt += 1
                results[idx] = None
            except Exception as ex:
                print(f"[worker exception] {ex}")
                results[idx] = None

            finished += 1
            print(
                f"Progress: {finished}/{total} ({finished/total:.1%}), "
                f"killed: {killed_cnt}, time: {time.time()-st:.1f}s",
                end="\r",
                flush=True,
            )
        time.sleep(0.0001)

    print()
    return results