import re
import subprocess
import editdistance
import difflib
import time
import random
from multiprocessing import get_context, current_process
from typing import Any, Callable, Iterable, List
from ctypes.util import find_library
import os
import shutil
from clang import cindex

def filter_code(code: str):
    if code == None:
        return True
    else:
        if code.count('\n') <= 3:
            return True
        else:
            return len(code.split(' ')) > 16384 or len(code) > 1e6

def clean_attrs(code: str):
    code = code.replace("static ", "")
    code = code.replace("inline ", "")
    code = code.replace("__inline__ ", "")
    code = code.replace("__attribute__((always_inline)) ", "")
    code = code.replace("__void ", "void ")
    code = code.replace("__int ", "int ")
    return code


def format_c_code(code: str, style='Google'):
    code = code.replace('\n\n', '\n')
    # Speciallized for exebench
    code = re.sub(r'^\s*#\s*\d+\s+"[^"]*"\s*$\n?', '', code, flags=re.MULTILINE)
    code = re.sub(r'^\s*#\s*\d+\s*', '', code, flags=re.MULTILINE)
    code = re.sub('/\\*.*?\\*/', '', code, flags=re.S)
   #code = re.sub('//.*', '', code)
    code = re.sub('^\\s*#\\s*\\d+.*$', '', code, flags=re.MULTILINE)
    code = clean_attrs(code)

    clang_format = shutil.which('clang-format')
    if clang_format:
        result = subprocess.run([clang_format, f'--style={style}'],
                               input=code.encode('utf-8'),
                               stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                               check=True)
        code = result.stdout.decode('utf-8')
    code = code.replace('\n\n', '\n')
    code = clean_attrs(code)
    return code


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


sketch_prefix = '<Sketch Start>'
sketch_post = "<Sketch End>\n"
def gen_sketch(code: str, unknown: bool = False) -> str:
    if unknown:
        return ''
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

sec_tag = "CONSTANT VIEWS:\n"
def simplify_asm(asm : str):
    text, data = asm.split(sec_tag)
    asm = text.replace("\t", " ")
    asm = asm.replace("%", "")
    asm = asm.replace(", ", ",")
    asm = asm.replace(".LBB_", "L")
    return asm + sec_tag + data

BB_TAG = ".LBB_"
def asm_sketch(asm: str):
    assert asm != None
    asm_text, _ = asm.split(sec_tag)
    asm_text = asm_text.replace("\t", " ")
    lines = asm_text.split("\n")
    ops = []
    for line in lines:
        if line.startswith(BB_TAG) or BB_TAG in line:
            ops.append(line)
        else:
            op = line.lstrip().split(" ")[0]
            ops.append(op)
    return "\n".join(ops)


def get_asm_name(asm: str):
    name_line = asm.split("\n")[0]
    return name_line.lstrip()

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



TOKEN_PATTERN = re.compile(
    r"""
    //[^\n]*                         | # single-line comment
    /\*.*?\*/                        | # multi-line comment
    "(?:\\.|[^"\\])*"                | # string literal
    '(?:\\.|[^'\\])*'                | # character literal
    0[xX][0-9a-fA-F]+                | # hexadecimal number
    0[bB][01]+                       | # binary number
    (?:\d+\.\d*|\.\d+)(?:[eE][+-]?\d+)?[fFlL]? |
    \d+(?:[eE][+-]?\d+)[fFlL]?       | # scientific notation
    \d+[uUlL]*                        | # integer literal
    [A-Za-z_]\w*                      | # identifier / keyword
    >>=|<<=|\+\+|--|->|&&|\|\||<=|>=|==|!=|
    \+=|-=|\*=|/=|%=|&=|\|=|\^=|<<|>>|
    [^\s]                               # other punctuation/operator
    """,
    re.VERBOSE | re.DOTALL,
)


def tokenize_c(code):
    if code is None:
        return []

    tokens = TOKEN_PATTERN.findall(code)

    # Ignore comments.
    return [
        token
        for token in tokens
        if not token.startswith("//")
        and not token.startswith("/*")
    ]


def token_level_similarity(ground_truth, pred):
    if ground_truth is None or pred is None:
        return 0.0

    gt_tokens = tokenize_c(ground_truth)
    pred_tokens = tokenize_c(pred)

    if not gt_tokens and not pred_tokens:
        return 1.0

    distance = editdistance.eval(gt_tokens, pred_tokens)
    denominator = max(len(gt_tokens), len(pred_tokens))

    return 1.0 - distance / denominator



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
        # Preserve ordering by retaining each index.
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
            if finished % n_parallel == 0:
                print(
                    f"Progress: {finished}/{total} ({finished/total:.1%}), "
                    f"killed: {killed_cnt}, time: {time.time()-st:.1f}s",
                    end="\r",
                    flush=True,
                )
        time.sleep(0.0001)

    print()
    return results

def auto_set_libclang():
    env_path = os.environ.get("LIBCLANG_PATH")
    if env_path and os.path.exists(env_path):
        cindex.Config.set_library_file(env_path)
        return env_path

    lib = find_library("clang")
    if lib:
        try:
            cindex.Config.set_library_file(lib)
            return lib
        except Exception:
            pass

    llvm_config = shutil.which("llvm-config")
    if llvm_config:
        try:
            libdir = subprocess.check_output(
                [llvm_config, "--libdir"], text=True
            ).strip()
            for name in ["libclang.so.1", "libclang.so"]:
                path = os.path.join(libdir, name)
                if os.path.exists(path):
                    cindex.Config.set_library_file(path)
                    return path
        except Exception:
            pass

    raise RuntimeError(
        "libclang not found. Please export LIBCLANG_PATH=/path/to/libclang.so, e.g., /usr/lib/llvm-14/lib/libclang.so.1"
    )
