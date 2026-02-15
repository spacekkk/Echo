import re
import subprocess
import editdistance
import difflib
import time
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
    code = re.sub('//.*', '', code)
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

def gen_sketch(code: str) -> str:
    sketch_lines = []
    for line in code.splitlines():
        if line.startswith('//'):
            continue
        clean = STRING_RE.sub('""', line)
        keywords = KEYWORD_RE.findall(clean)
        if not keywords:
            continue
        indent = ' ' * (len(line) - len(line.lstrip()))
        sketch_lines.append(f"//{indent} {' '.join(keywords)}")
    return '\n'.join(sketch_lines)


def simplify_asm(asm : str):
    lines = asm.split("\n")
    text, data = [], []
    is_data = False
    for line in lines:
        if ".rodata" in line:
            is_data = True 
        if is_data:
            data.append(line)
        else:
            text.append(line)
    asm = "\n".join(text)
    asm = asm.replace("\t", " ")
    asm = asm.replace("%", "")
    asm = asm.replace(", ", ",")
    asm = asm.replace(".LBB_", "L")
    data_str = "\n".join(data)
    if len(data) > 0:
        data_str = "\n" + data_str
    return asm + data_str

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
from multiprocessing import get_context, current_process
from typing import Any, Callable, Iterable, List, Optional

def _worker(run_func, arg, idx: int, shared_results):
    try:
        res = run_func(arg)
        shared_results[idx] = res
    except Exception as ex:
        print(f"[{current_process().name}] Exception on arg={arg}: {ex}")
        shared_results[idx] = None
import time
from multiprocessing import get_context
from typing import Any, Callable, List


def safe_run(
    n_parallel: int,
    run_func: Callable[[Any], Any],
    args: List[Any],
    timeout: int = 120,
    ctx: str = "spawn",
):
    if not args:
        return []
    mp_ctx = get_context(ctx)
    manager = mp_ctx.Manager()
    results = manager.list([None] * len(args))
    idx = 0
    running = []
    finished = 0
    killed_cnt = 0
    total = len(args)
    st = time.time()
    while idx < len(args) or running:
        # launch
        while idx < len(args) and len(running) < n_parallel:
            p = mp_ctx.Process(
                target=_worker,
                args=(run_func, args[idx], idx, results),
            )
            p.start()
            running.append((time.time(), p, idx))
            idx += 1
        # reap / timeout
        for start_time, proc, task_idx in running[:]:
            proc.join(timeout=0)
            if not proc.is_alive():
                try:
                    proc.close()
                except Exception:
                    pass
                running.remove((start_time, proc, task_idx))
                finished += 1
                print(
                    f"Progress: {finished}/{total} ({finished/total:.1%}), killed : {killed_cnt}, time : {time.time() - st}",
                    end="\r",
                    flush=True,
                )
                continue
            elapsed = time.time() - start_time
            if elapsed >= timeout:
                killed_cnt += 1
                proc.terminate()
                proc.join()
                try:
                    proc.close()
                except Exception:
                    pass
                results[task_idx] = None
                running.remove((start_time, proc, task_idx))
                finished += 1
        time.sleep(0.05)
    print()  # final newline
    return list(results)