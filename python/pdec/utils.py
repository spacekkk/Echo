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


def reset_directory(path: os.PathLike[str] | str) -> None:
    """Replace ``path`` with an empty directory."""
    path = os.fspath(path)
    if os.path.exists(path):
        shutil.rmtree(path)
    os.makedirs(path, exist_ok=True)


def sanitize_filename_component(value: str, *, empty: str = "default") -> str:
    """Convert a shell-style option string into a portable filename part."""
    import shlex

    parts = shlex.split(value)
    if not parts:
        return empty
    return "_".join(
        part.lstrip("-").replace("/", "_").replace("=", "-").replace(" ", "_")
        for part in parts
    )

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

def simplify_asm(asm: str):
    lines = asm.splitlines(keepends=True)
    split_idx = None
    for i, line in enumerate(lines):
        if line.startswith(("CONSTANTS", "DATA")):
            split_idx = i
            break
    if split_idx is None:
        return asm
    text = "".join(lines[:split_idx])
    data = "".join(lines[split_idx:])
    text = text.replace("\t", " ")
    text = text.replace("%", "")
    text = text.replace(", ", ",")
    text = text.replace(".BB_", "L")
    return text + data

def get_asm_inst_num(asm: str):
    if asm == None:
        return 0
    lines = asm.splitlines(keepends=True)
    split_idx = None
    for i, line in enumerate(lines):
        if line.startswith(("CONSTANTS", "DATA")):
            return i
    return i


def get_asm_name(asm: str):
    name_line = asm.split("\n")[0]
    return name_line.lstrip()

def gen_diff(truth: str, wrong: str):
    def lines(s: str):
        return [line + "\n" for line in s.splitlines()]

    return "".join(
        difflib.unified_diff(
            lines(wrong),
            lines(truth),
            fromfile="pred.asm",
            tofile="truth.asm",
        )
    )

def edit_dist(ground_truth, pred):
    if ground_truth == None or pred == None:
        return 1
    ed = editdistance.eval(ground_truth.rstrip(), pred.rstrip())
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
