import re
import subprocess
import editdistance
import difflib
import ast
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
            lines(normalize_asm_for_comparison(wrong)),
            lines(normalize_asm_for_comparison(truth)),
            fromfile="pred.asm",
            tofile="truth.asm",
        )
    )

def normalize_asm_for_comparison(asm):
    if asm is None:
        return None

    zero_re = re.compile(
        r"^\s*\.zero\s+(?:0[xX][0-9A-Fa-f]+|\d+)\s*$",
        re.IGNORECASE,
    )
    lines = [
        line for line in asm.splitlines()
        if not zero_re.match(line)
    ]
    single_ascii_re = re.compile(
        r'^(\s*)\.ascii\s+"([^"\\])"\s*$',
        re.IGNORECASE,
    )
    canonical_lines = []
    for line in lines:
        match = single_ascii_re.match(line)
        if match and ord(match.group(2)) <= 0x7F:
            canonical_lines.append(
                f"{match.group(1)}.byte 0x{ord(match.group(2)):02x}"
            )
        else:
            ascii_match = re.match(
                r'^(\s*)\.ascii\s+("(?:\\.|[^"\\])*")\s*$',
                line,
                re.IGNORECASE,
            )
            if ascii_match:
                try:
                    value = ast.literal_eval(ascii_match.group(2)).encode(
                        "latin-1"
                    )
                except (SyntaxError, ValueError, UnicodeEncodeError):
                    canonical_lines.append(line)
                else:
                    canonical_lines.extend(
                        f"{ascii_match.group(1)}.byte 0x{byte:02x}"
                        for byte in value
                    )
            else:
                canonical_lines.append(line)
    lines = canonical_lines
    stack_re = re.compile(
        r"^\s*(sub|add)([bwlq]?)\s+\$((?:0[xX][0-9A-Fa-f]+)|(?:\d+))"
        r"\s*,\s*(%(?:e|r)sp)\s*$",
        re.IGNORECASE,
    )
    ret_re = re.compile(r"^\s*(?:ret|retq)\b", re.IGNORECASE)
    label_re = re.compile(r"^\s*(?:BB_\d+|\.L[A-Za-z0-9_.$]+):\s*$")
    self_xor_re = re.compile(
        r"^\s*xor[bwlq]?\s+(%[A-Za-z0-9]+)\s*,\s*\1\s*$",
        re.IGNORECASE,
    )
    output = []
    index = 0
    while index < len(lines):
        # A fall-through return immediately followed by a labelled return has
        # exactly the same observable control flow as the labelled return
        # alone: fall-through reaches a return in either form, and incoming
        # branches still reach the retained label. Compilers differ on whether
        # they merge these identical return sites.
        if (
            index + 2 < len(lines)
            and ret_re.match(lines[index])
            and label_re.match(lines[index + 1])
            and lines[index].strip().lower()
            == lines[index + 2].strip().lower()
        ):
            index += 1
            continue
        first = stack_re.match(lines[index])
        second = stack_re.match(lines[index + 1]) if index + 1 < len(lines) else None
        if (
            first and second and index + 2 < len(lines)
            and first.group(1).lower() == "sub"
            and second.group(1).lower() == "add"
            and first.group(2).lower() == second.group(2).lower()
            and int(first.group(3), 0) == int(second.group(3), 0)
            and first.group(4).lower() == second.group(4).lower()
            and ret_re.match(lines[index + 2])
        ):
            index += 2
            continue
        output.append(lines[index])
        index += 1

    # Register allocation may reorder adjacent independent zero idioms. Each
    # self-xor writes only its own register and leaves the same final flags, so
    # a consecutive run can be sorted without hiding data-flow differences.
    canonical = []
    index = 0
    while index < len(output):
        if not self_xor_re.match(output[index]):
            canonical.append(output[index])
            index += 1
            continue
        end = index + 1
        while end < len(output) and self_xor_re.match(output[end]):
            end += 1
        canonical.extend(sorted(output[index:end], key=str.lower))
        index = end
    return "\n".join(canonical).rstrip()


def edit_dist(ground_truth, pred):
    if ground_truth == None or pred == None:
        return 1
    ground_truth = normalize_asm_for_comparison(ground_truth)
    pred = normalize_asm_for_comparison(pred)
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
