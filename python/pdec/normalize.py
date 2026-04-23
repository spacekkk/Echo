import os
import argparse
from collections import OrderedDict, defaultdict
from clang import cindex
from pdec.utils import *

auto_set_libclang()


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


def build_preprocessor_ranges(code):
    ranges = []
    pos = 0
    for line in code.splitlines(keepends=True):
        if line.lstrip().startswith("#"):
            ranges.append((pos, pos + len(line)))
        pos += len(line)
    return ranges


def in_ranges(x, ranges):
    for l, r in ranges:
        if l <= x < r:
            return True
    return False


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


def token_for_decl(cur, main_file):
    if not cur.spelling:
        return None
    return (
        token_at_location(cur, main_file, cur.spelling)
        or last_named_token(cur, main_file, cur.spelling)
        or first_named_token(cur, main_file, cur.spelling)
    )


def token_for_ref(cur, main_file, name):
    if not name:
        return None
    return (
        token_at_location(cur, main_file, name)
        or first_named_token(cur, main_file, name)
        or last_named_token(cur, main_file, name)
    )


def add_repl(repls, tok, text, pp_ranges=None):
    if tok is None or not text:
        return

    s = tok.extent.start.offset
    e = tok.extent.end.offset

    if pp_ranges is not None and in_ranges(s, pp_ranges):
        return

    repls[s] = (e, text)


def replace_backwards(code, repls):
    for s in sorted(repls.keys(), reverse=True):
        e, text = repls[s]
        code = code[:s] + text + code[e:]
    return code


def has_function_body(cur):
    if cur.kind != cindex.CursorKind.FUNCTION_DECL:
        return False

    for ch in cur.get_children():
        if ch.kind == cindex.CursorKind.COMPOUND_STMT:
            return True

    toks = list(cur.get_tokens())
    return any(tok.spelling == "{" for tok in toks)


def is_global_var_decl(cur):
    if cur.kind != cindex.CursorKind.VAR_DECL:
        return False
    p = cur.semantic_parent
    return p is not None and p.kind == cindex.CursorKind.TRANSLATION_UNIT


def is_local_var_decl(cur):
    return cur.kind in (cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL) and not is_global_var_decl(cur)


def is_type_decl(cur):
    kinds = {
        cindex.CursorKind.TYPEDEF_DECL,
        cindex.CursorKind.STRUCT_DECL,
        cindex.CursorKind.UNION_DECL,
        cindex.CursorKind.ENUM_DECL,
    }
    class_decl = getattr(cindex.CursorKind, "CLASS_DECL", None)
    if class_decl is not None:
        kinds.add(class_decl)
    return cur.kind in kinds and bool(cur.spelling)


def get_field_parent_record_usr(field_decl):
    if field_decl is None or field_decl.kind != cindex.CursorKind.FIELD_DECL:
        return None
    parent = field_decl.semantic_parent
    if parent is None:
        return None
    return usr_of(parent)


def collect_ident_tokens_by_spelling(cur, main_file):
    mp = defaultdict(list)
    for tok in ident_tokens_in_extent(cur, main_file):
        mp[tok.spelling].append(tok)
    return mp


def normalize_c_code(code, filename="input.c", clang_args=None):
    index = cindex.Index.create()
    tu = index.parse(
        path=filename,
        args=clang_args or [],
        unsaved_files=[(filename, code)],
        options=cindex.TranslationUnit.PARSE_DETAILED_PROCESSING_RECORD,
    )

    main_file = tu.spelling
    pp_ranges = build_preprocessor_ranges(code)

    nodes = [n for n in walk(tu.cursor) if cursor_file(n) == main_file]
    all_tokens = [
        tok for tok in tu.get_tokens(extent=tu.cursor.extent)
        if is_main_file(tok.location, main_file)
    ]

    repls = {}

    func_map = OrderedDict()
    func_name_map = {}

    global_var_map = OrderedDict()
    global_var_name_map = {}

    # local vars: same original spelling -> same normalized name
    local_var_name_map = OrderedDict()

    type_map = OrderedDict()
    type_name_map = {}

    # per-record field map: same field spelling in same record -> same normalized name
    field_name_map_by_record = defaultdict(OrderedDict)

    next_func = 1
    next_g = 1
    next_v = 1
    next_t = 1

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
        nonlocal next_func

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
            while f"func{next_func}" == "func0":
                next_func += 1
            func_map[u] = f"func{next_func}"
            next_func += 1

        if old:
            func_name_map[old] = func_map[u]
        return func_map[u]

    def get_global_var_name(u, old):
        nonlocal next_g
        if u not in global_var_map:
            global_var_map[u] = f"G{next_g}"
            next_g += 1
        if old:
            global_var_name_map[old] = global_var_map[u]
        return global_var_map[u]

    def get_local_var_name(old):
        nonlocal next_v
        if not old:
            return None
        if old not in local_var_name_map:
            local_var_name_map[old] = f"v{next_v}"
            next_v += 1
        return local_var_name_map[old]

    def get_type_name(u, old):
        nonlocal next_t
        if u not in type_map:
            type_map[u] = f"T{next_t}"
            next_t += 1
        if old:
            type_name_map[old] = type_map[u]
        return type_map[u]

    def get_field_name(field_decl):
        rec_usr = get_field_parent_record_usr(field_decl)
        if rec_usr is None or not field_decl.spelling:
            return None
        mp = field_name_map_by_record[rec_usr]
        if field_decl.spelling not in mp:
            mp[field_decl.spelling] = f"f{len(mp)}"
        return mp[field_decl.spelling]

    # assign names first
    for cur in nodes:
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            get_func_name(usr_of(cur), cur.spelling)

        elif is_global_var_decl(cur) and cur.spelling:
            get_global_var_name(usr_of(cur), cur.spelling)

        elif is_local_var_decl(cur) and cur.spelling:
            get_local_var_name(cur.spelling)

        elif is_type_decl(cur) and cur.spelling:
            get_type_name(usr_of(cur), cur.spelling)

        elif cur.kind == cindex.CursorKind.FIELD_DECL and cur.spelling:
            get_field_name(cur)

    # rename declarations
    for cur in nodes:
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            add_repl(
                repls,
                token_for_decl(cur, main_file),
                get_func_name(usr_of(cur), cur.spelling),
                pp_ranges,
            )

        elif is_global_var_decl(cur) and cur.spelling:
            add_repl(
                repls,
                token_for_decl(cur, main_file),
                get_global_var_name(usr_of(cur), cur.spelling),
                pp_ranges,
            )

        elif is_local_var_decl(cur) and cur.spelling:
            add_repl(
                repls,
                token_for_decl(cur, main_file),
                get_local_var_name(cur.spelling),
                pp_ranges,
            )

        elif is_type_decl(cur) and cur.spelling:
            add_repl(
                repls,
                token_for_decl(cur, main_file),
                get_type_name(usr_of(cur), cur.spelling),
                pp_ranges,
            )

        elif cur.kind == cindex.CursorKind.FIELD_DECL and cur.spelling:
            add_repl(
                repls,
                token_for_decl(cur, main_file),
                get_field_name(cur),
                pp_ranges,
            )

    # rename references from AST
    for cur in nodes:
        ref = getattr(cur, "referenced", None)
        if ref is None:
            continue
        ref = ref.canonical

        if cursor_file(ref) != main_file:
            continue

        if ref.kind == cindex.CursorKind.FUNCTION_DECL and ref.spelling:
            add_repl(
                repls,
                token_for_ref(cur, main_file, ref.spelling),
                get_func_name(usr_of(ref), ref.spelling),
                pp_ranges,
            )
            continue

        if ref.kind in (cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL) and ref.spelling:
            if is_global_var_decl(ref):
                new_name = get_global_var_name(usr_of(ref), ref.spelling)
            else:
                new_name = get_local_var_name(ref.spelling)
            add_repl(
                repls,
                token_for_ref(cur, main_file, ref.spelling),
                new_name,
                pp_ranges,
            )
            continue

        if is_type_decl(ref) and ref.spelling:
            add_repl(
                repls,
                token_for_ref(cur, main_file, ref.spelling),
                get_type_name(usr_of(ref), ref.spelling),
                pp_ranges,
            )
            continue

        if ref.kind == cindex.CursorKind.FIELD_DECL and ref.spelling:
            add_repl(
                repls,
                token_for_ref(cur, main_file, ref.spelling),
                get_field_name(ref),
                pp_ranges,
            )
            continue

    # handle TYPE_REF explicitly
    for cur in nodes:
        if cur.kind != cindex.CursorKind.TYPE_REF:
            continue

        ref = getattr(cur, "referenced", None)
        if ref is None:
            continue
        ref = ref.canonical

        if cursor_file(ref) != main_file:
            continue

        if is_type_decl(ref) and ref.spelling:
            add_repl(
                repls,
                token_for_ref(cur, main_file, ref.spelling),
                get_type_name(usr_of(ref), ref.spelling),
                pp_ranges,
            )

    # rename type tokens inside declaration extents
    for cur in nodes:
        if cur.kind not in (
            cindex.CursorKind.TYPEDEF_DECL,
            cindex.CursorKind.FUNCTION_DECL,
            cindex.CursorKind.VAR_DECL,
            cindex.CursorKind.PARM_DECL,
            cindex.CursorKind.STRUCT_DECL,
            cindex.CursorKind.UNION_DECL,
            cindex.CursorKind.ENUM_DECL,
        ):
            continue

        spelling_to_toks = collect_ident_tokens_by_spelling(cur, main_file)
        for old_name, toks in spelling_to_toks.items():
            new_name = type_name_map.get(old_name)
            if new_name is None:
                continue
            for tok in toks:
                add_repl(repls, tok, new_name, pp_ranges)

    # conservative fallback
    replaced_offsets = set(repls.keys())
    n = len(all_tokens)

    for i, tok in enumerate(all_tokens):
        if tok.kind != cindex.TokenKind.IDENTIFIER:
            continue

        s = tok.extent.start.offset
        if s in replaced_offsets:
            continue
        if in_ranges(s, pp_ranges):
            continue

        prev_sp = all_tokens[i - 1].spelling if i - 1 >= 0 else None
        next_sp = all_tokens[i + 1].spelling if i + 1 < n else None
        name = tok.spelling

        if next_sp == "(" and name in func_name_map:
            repls[s] = (tok.extent.end.offset, func_name_map[name])
            continue

        if name in type_name_map:
            repls[s] = (tok.extent.end.offset, type_name_map[name])
            continue

        if name in global_var_name_map:
            repls[s] = (tok.extent.end.offset, global_var_name_map[name])
            continue

        if name in local_var_name_map:
            repls[s] = (tok.extent.end.offset, local_var_name_map[name])
            continue

        if prev_sp in (".", "->"):
            for mp in field_name_map_by_record.values():
                if name in mp:
                    repls[s] = (tok.extent.end.offset, mp[name])
                    break

    return replace_backwards(code, repls)


def main():
    parser = argparse.ArgumentParser(
        description="Normalize names in C source using libclang."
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