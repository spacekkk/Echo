import os
import argparse
from collections import OrderedDict
from clang import cindex


try:
  # cindex.Config.set_library_file("/usr/lib/llvm-14/lib/libclang.so.1")
    cindex.Config.set_library_file("/nfs_global/S/bijun/work/super/PDec/scripts/cc/clang/14/lib/libclang.so")
except Exception as ex:
    print(ex)
    print("Please set proper libclang.so path")

def is_main_file(loc, main_file):
    return loc.file is not None and loc.file.name == main_file


def cursor_file(cur):
    return cur.location.file.name if cur.location.file is not None else None


def walk(cur):
    yield cur
    for ch in cur.get_children():
        yield from walk(ch)


def usr_of(cur):
    if cur is None:
        return None
    cur = cur.canonical
    usr = cur.get_usr()
    if usr:
        return usr
    off = getattr(cur.location, "offset", -1)
    return f"{cur.kind}:{cur.spelling}:{off}"


def ident_tokens_in_extent(cur, main_file):
    return [
        tok for tok in cur.get_tokens()
        if tok.kind == cindex.TokenKind.IDENTIFIER and is_main_file(tok.location, main_file)
    ]


def first_named_token(cur, main_file, name):
    for tok in ident_tokens_in_extent(cur, main_file):
        if tok.spelling == name:
            return tok
    return None


def last_named_token(cur, main_file, name):
    toks = ident_tokens_in_extent(cur, main_file)
    for tok in reversed(toks):
        if tok.spelling == name:
            return tok
    return None


def token_at_location(cur, main_file, name=None):
    loc = cur.location
    if not is_main_file(loc, main_file):
        return None

    toks = ident_tokens_in_extent(cur, main_file)
    for tok in toks:
        if tok.location.line == loc.line and tok.location.column == loc.column:
            if name is None or tok.spelling == name:
                return tok

    if name is not None:
        for tok in toks:
            if tok.spelling == name:
                return tok

    return None


def add_repl(repls, tok, text):
    if tok is None or not text:
        return
    s = tok.extent.start.offset
    e = tok.extent.end.offset
    repls[s] = (e, text)


def replace_backwards(code, repls):
    for s in sorted(repls.keys(), reverse=True):
        e, text = repls[s]
        code = code[:s] + text + code[e:]
    return code


def has_function_body(cur):
    if cur.kind != cindex.CursorKind.FUNCTION_DECL:
        return False

    # 先看 semantic tree
    for ch in cur.get_children():
        if ch.kind == cindex.CursorKind.COMPOUND_STMT:
            return True

    # 再看 token，声明原型通常以 ';' 结尾，定义通常有 '{'
    toks = list(cur.get_tokens())
    return any(tok.spelling == "{" for tok in toks)


def normalize_c_code(code, filename="input.c", clang_args=None):
    index = cindex.Index.create()
    tu = index.parse(
        path=filename,
        args=clang_args or [],
        unsaved_files=[(filename, code)],
        options=cindex.TranslationUnit.PARSE_DETAILED_PROCESSING_RECORD,
    )

    main_file = tu.spelling
    nodes = [n for n in walk(tu.cursor) if cursor_file(n) == main_file]
    all_tokens = [
        tok for tok in tu.get_tokens(extent=tu.cursor.extent)
        if is_main_file(tok.location, main_file)
    ]

    func_map = OrderedDict()
    func_name_map = {}
    next_f = 1

    defined_funcs = [
        cur for cur in nodes
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling and has_function_body(cur)
    ]

    forced_func0_usr = None
    if defined_funcs:
        first_defined = defined_funcs[0]
        if first_defined.spelling != "func0":
            forced_func0_usr = usr_of(first_defined)

    def get_func_name(u, old):
        nonlocal next_f

        if u == forced_func0_usr:
            if u not in func_map:
                func_map[u] = "func0"
            if old:
                func_name_map[old] = "func0"
            return "func0"

        if old == "func0":
            if u not in func_map:
                func_map[u] = "func0"
            if old:
                func_name_map[old] = "func0"
            return "func0"

        if u not in func_map:
            while f"func{next_f}" == "func0":
                next_f += 1
            func_map[u] = f"func{next_f}"
            next_f += 1

        if old:
            func_name_map[old] = func_map[u]
        return func_map[u]

    # 先给所有函数分配名字
    for cur in nodes:
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            get_func_name(usr_of(cur), cur.spelling)

    repls = {}

    for cur in nodes:
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            tok = (
                token_at_location(cur, main_file, cur.spelling)
                or last_named_token(cur, main_file, cur.spelling)
                or first_named_token(cur, main_file, cur.spelling)
            )
            add_repl(repls, tok, get_func_name(usr_of(cur), cur.spelling))

        elif cur.kind == cindex.CursorKind.DECL_REF_EXPR:
            ref = cur.referenced
            if ref is None or not ref.spelling:
                continue
            if ref.kind != cindex.CursorKind.FUNCTION_DECL:
                continue
            if cursor_file(ref) != main_file:
                continue

            tok = (
                token_at_location(cur, main_file, ref.spelling)
                or first_named_token(cur, main_file, ref.spelling)
                or last_named_token(cur, main_file, ref.spelling)
            )
            add_repl(repls, tok, get_func_name(usr_of(ref), ref.spelling))

    # 轻量 fallback：只补 “名字后面紧跟 (” 的函数样式 token
    replaced_offsets = set(repls.keys())
    n = len(all_tokens)

    for i, tok in enumerate(all_tokens):
        if tok.kind != cindex.TokenKind.IDENTIFIER:
            continue

        s = tok.extent.start.offset
        if s in replaced_offsets:
            continue

        next_sp = all_tokens[i + 1].spelling if i + 1 < n else None
        if next_sp != "(":
            continue

        new_name = func_name_map.get(tok.spelling)
        if new_name:
            repls[s] = (tok.extent.end.offset, new_name)

    return replace_backwards(code, repls)


def main():
    parser = argparse.ArgumentParser(
        description="Rename only function names in C source using libclang."
    )
    parser.add_argument("input", help="Input C source file")
    parser.add_argument(
        "--clang-arg",
        action="append",
        default=[],
        help="Extra clang argument, can be repeated",
    )
    parser.add_argument(
        "-o",
        "--output",
        default=None,
        help="Output file path; default prints to stdout",
    )
    args = parser.parse_args()

    input_path = os.path.abspath(args.input)
    with open(input_path, "r", encoding="utf-8") as f:
        code = f.read()

    normalized = normalize_c_code(
        code=code,
        filename=input_path,
        clang_args=args.clang_arg,
    )

    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(normalized)
    else:
        print(normalized)


if __name__ == "__main__":
    main()