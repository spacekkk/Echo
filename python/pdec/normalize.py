import argparse
from collections import OrderedDict, defaultdict
from clang import cindex
try:
    cindex.Config.set_library_file("/usr/lib/llvm-14/lib/libclang.so.1")
except:
    try:
        cindex.Config.set_library_file("../../scripts/cc/clang/14/lib/libclang.so")
    except Exception as ex:
        print(ex)
        print("Please set proper libclang.so path")

TYPE_DECL_KINDS = {
    cindex.CursorKind.STRUCT_DECL,
    cindex.CursorKind.UNION_DECL,
    cindex.CursorKind.ENUM_DECL,
    cindex.CursorKind.TYPEDEF_DECL,
}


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
    for ch in cur.get_children():
        if ch.kind == cindex.CursorKind.COMPOUND_STMT:
            return True
    return False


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

    type_map = OrderedDict()
    func_map = OrderedDict()
    global_var_map = OrderedDict()
    local_var_map = OrderedDict()
    field_map = defaultdict(OrderedDict)

    type_name_map = {}
    func_name_map = {}
    global_var_name_map = {}

    next_t = 1
    next_f = 1
    next_g = 0
    next_v = 0

    defined_funcs = [
        cur for cur in nodes
        if cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling and has_function_body(cur)
    ]
    forced_func0_usr = None
    if len(defined_funcs) == 1:
        only_func = defined_funcs[0]
        if only_func.spelling != "func0":
            forced_func0_usr = usr_of(only_func)

    def get_type_name(u, old=None):
        nonlocal next_t
        if u not in type_map:
            type_map[u] = f"T{next_t}"
            next_t += 1
        if old:
            type_name_map[old] = type_map[u]
        return type_map[u]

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
            return "func0"

        if u not in func_map:
            while f"func{next_f}" == "func0":
                next_f += 1
            func_map[u] = f"func{next_f}"
            next_f += 1

        if old:
            func_name_map[old] = func_map[u]
        return func_map[u]

    def is_global_var(cur):
        p = cur.semantic_parent
        return p is not None and p.kind == cindex.CursorKind.TRANSLATION_UNIT

    def get_var_name(cur):
        nonlocal next_g, next_v
        u = usr_of(cur)
        if is_global_var(cur):
            if u not in global_var_map:
                global_var_map[u] = f"g{next_g}"
                next_g += 1
            return global_var_map[u]
        if u not in local_var_map:
            local_var_map[u] = f"v{next_v}"
            next_v += 1
        return local_var_map[u]

    def get_field_name(parent_u, old):
        m = field_map[parent_u]
        if old not in m:
            m[old] = f"field{len(m)}"
        return m[old]

    func_scopes = []
    block_scopes = []

    for cur in nodes:
        if cur.kind in TYPE_DECL_KINDS and cur.spelling:
            get_type_name(usr_of(cur), cur.spelling)

        elif cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            get_func_name(usr_of(cur), cur.spelling)
            func_scopes.append({
                "start": cur.extent.start.offset,
                "end": cur.extent.end.offset,
                "vars": {}
            })

        elif cur.kind == cindex.CursorKind.COMPOUND_STMT:
            block_scopes.append({
                "start": cur.extent.start.offset,
                "end": cur.extent.end.offset,
                "vars": {}
            })

        elif cur.kind in {cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL} and cur.spelling:
            new_name = get_var_name(cur)
            if is_global_var(cur):
                global_var_name_map[cur.spelling] = new_name

        elif cur.kind == cindex.CursorKind.FIELD_DECL and cur.spelling:
            get_field_name(usr_of(cur.semantic_parent), cur.spelling)

    all_scopes = sorted(func_scopes + block_scopes, key=lambda x: (x["start"], -(x["end"] - x["start"])))

    def innermost_scope_at(offset):
        best = None
        for sc in all_scopes:
            if sc["start"] <= offset <= sc["end"]:
                if best is None or (sc["start"] >= best["start"] and sc["end"] <= best["end"]):
                    best = sc
        return best

    for cur in nodes:
        if cur.kind in {cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL} and cur.spelling and not is_global_var(cur):
            sc = innermost_scope_at(cur.location.offset)
            if sc is not None:
                sc["vars"][cur.spelling] = get_var_name(cur)

    repls = {}
    field_decl_done = set()

    for cur in nodes:
        if cur.kind in {
            cindex.CursorKind.STRUCT_DECL,
            cindex.CursorKind.UNION_DECL,
            cindex.CursorKind.ENUM_DECL,
        } and cur.spelling:
            tok = token_at_location(cur, main_file, cur.spelling) or first_named_token(cur, main_file, cur.spelling)
            add_repl(repls, tok, get_type_name(usr_of(cur), cur.spelling))

        elif cur.kind == cindex.CursorKind.TYPEDEF_DECL and cur.spelling:
            tok = token_at_location(cur, main_file, cur.spelling) or last_named_token(cur, main_file, cur.spelling)
            add_repl(repls, tok, get_type_name(usr_of(cur), cur.spelling))

        elif cur.kind == cindex.CursorKind.TYPE_REF:
            ref = cur.referenced
            if ref is None or cursor_file(ref) != main_file or not ref.spelling:
                continue
            tok = token_at_location(cur, main_file, ref.spelling) or last_named_token(cur, main_file, ref.spelling)
            add_repl(repls, tok, get_type_name(usr_of(ref), ref.spelling))

        elif cur.kind == cindex.CursorKind.FUNCTION_DECL and cur.spelling:
            tok = token_at_location(cur, main_file, cur.spelling) or last_named_token(cur, main_file, cur.spelling)
            add_repl(repls, tok, get_func_name(usr_of(cur), cur.spelling))

        elif cur.kind in {cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL} and cur.spelling:
            tok = token_at_location(cur, main_file, cur.spelling) or last_named_token(cur, main_file, cur.spelling)
            add_repl(repls, tok, get_var_name(cur))

        elif cur.kind == cindex.CursorKind.FIELD_DECL and cur.spelling:
            tok = token_at_location(cur, main_file, cur.spelling) or last_named_token(cur, main_file, cur.spelling)
            parent_u = usr_of(cur.semantic_parent)
            new_name = get_field_name(parent_u, cur.spelling)
            add_repl(repls, tok, new_name)
            field_decl_done.add((parent_u, cur.spelling))

        elif cur.kind == cindex.CursorKind.MEMBER_REF_EXPR:
            ref = cur.referenced
            if ref is None or ref.kind != cindex.CursorKind.FIELD_DECL or not ref.spelling:
                continue
            parent_u = usr_of(ref.semantic_parent)
            if (parent_u, ref.spelling) not in field_decl_done:
                continue
            tok = token_at_location(cur, main_file, ref.spelling) or last_named_token(cur, main_file, ref.spelling)
            add_repl(repls, tok, get_field_name(parent_u, ref.spelling))

        elif cur.kind == cindex.CursorKind.DECL_REF_EXPR:
            ref = cur.referenced
            if ref is None or cursor_file(ref) != main_file or not ref.spelling:
                continue
            tok = token_at_location(cur, main_file, ref.spelling) or first_named_token(cur, main_file, ref.spelling)
            if ref.kind == cindex.CursorKind.FUNCTION_DECL:
                add_repl(repls, tok, get_func_name(usr_of(ref), ref.spelling))
            elif ref.kind in {cindex.CursorKind.VAR_DECL, cindex.CursorKind.PARM_DECL}:
                add_repl(repls, tok, get_var_name(ref))

    replaced_offsets = set(repls.keys())

    def scope_var_name(tok):
        best = None
        off = tok.extent.start.offset
        for sc in all_scopes:
            if sc["start"] <= off <= sc["end"] and tok.spelling in sc["vars"]:
                if best is None or (sc["start"] >= best["start"] and sc["end"] <= best["end"]):
                    best = sc
        if best is not None:
            return best["vars"][tok.spelling]
        return global_var_name_map.get(tok.spelling)

    n = len(all_tokens)
    for i, tok in enumerate(all_tokens):
        if tok.kind != cindex.TokenKind.IDENTIFIER:
            continue
        s = tok.extent.start.offset
        if s in replaced_offsets:
            continue

        prev_sp = all_tokens[i - 1].spelling if i > 0 else None
        next_sp = all_tokens[i + 1].spelling if i + 1 < n else None

        if prev_sp in {"struct", "union", "enum"} and tok.spelling in type_name_map:
            repls[s] = (tok.extent.end.offset, type_name_map[tok.spelling])
            continue

        if next_sp == "(" and tok.spelling in func_name_map:
            repls[s] = (tok.extent.end.offset, func_name_map[tok.spelling])
            continue

        vname = scope_var_name(tok)
        if vname:
            repls[s] = (tok.extent.end.offset, vname)

    return replace_backwards(code, repls)