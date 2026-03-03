
from tree_sitter import Language, Parser
import tree_sitter_c as tsc
from pdec.utils import gen_sketch

C_LANG = Language(tsc.language())
parser = Parser(C_LANG)

CONTROL_TYPES = {
    "if_statement",
    "while_statement",
    "for_statement",
    "do_statement",
    "switch_statement",
    "case_statement",
    "goto_statement",
    "compound_statement",
    "translation_unit"
}

leaf_map = {
    "type_identifier": "TY",
    "identifier": "ID",
    "number_literal": "NL",
    "field_identifier": "FI",
    "string_content": "SC",
    "escape_sequence": "ES",
    "character": "CH",
    "statement_identifier": "SI",
}

preserved = {"true", "false", "NULL", "scalar_t__"}

sep_tag = "\n__Details__:\n"
#sep_tag = "\n<<<SEP>>>\n"
line_sep = " ;\n"
val_sep = " "


def normalize_code(code: str, sketch: bool = False) -> str:
    code_bytes = code.encode("utf-8")
    tree = parser.parse(code_bytes)
    root = tree.root_node
    leaves = []
    stack = [root]
    while stack:
        node = stack.pop()
        if node.type == "string_literal":
            leaves.append((node.start_byte, node.end_byte, "string_content"))
            continue
        if node.child_count == 0:
            leaves.append((node.start_byte, node.end_byte, node.type))
        else:
            for ch in reversed(node.children):
                stack.append(ch)
    leaves.sort(key=lambda x: x[0])
    out = bytearray()
    cursor = 0
    content2name = {}
    type2content = {t: [] for t in leaf_map}
    for start, end, t in leaves:
        if start > cursor:
            out += code_bytes[cursor:start]
        content_bytes = code_bytes[start:end]
        content_str = content_bytes.decode("utf-8", errors="replace")
        if t == "type_identifier" and "TYPE_" in content_str:
          # Ignore synthesized
            out += content_bytes
        elif t in leaf_map and not content_str in preserved:
            key = t + ":" + content_str
            if key not in content2name:
                new_name = f"${leaf_map[t]}{len(type2content[t])}_"
                content2name[key] = new_name
                type2content[t].append(key)
            replacement = content2name[key].encode("utf-8")
            out += replacement
        else:
            out += content_bytes
        cursor = end
    out += code_bytes[cursor:]
    code_part = out.decode("utf-8", errors="replace")
    detail_part = ""
    for t in leaf_map:
        for key in type2content[t]:
            name = content2name[key]
            original = key[len(t)+1:]
            detail_part += f"{name}{val_sep}{original}{line_sep}"
    if sketch:
        code_sketch = gen_sketch(code)
        return "\nSketch:\n" + sep_tag.join([code_sketch, code_part, detail_part])
    else:
        return sep_tag.join([code_part, detail_part])


def recover_code(n_code: str, sketch: bool = False):
    assert sep_tag in n_code
    lines = n_code.splitlines()
    if sketch:
        _, code, detail_part = n_code.split(sep_tag)
    else:
        code, detail_part = n_code.split(sep_tag)
    name2content = {}
    for line in detail_part.split(line_sep):
        if not line.startswith("$"):
            continue
        name = line.split(val_sep)[0]
        content = val_sep.join(line.split(val_sep)[1:])
        name2content[name] = content
    for name, content in name2content.items():
        code = code.replace(name, content)
    return code



# demo
if __name__ == "__main__":
    code = r"""
#define NULL ((void*)0)
typedef unsigned long size_t;
typedef long intptr_t;
typedef unsigned long uintptr_t;
typedef long scalar_t__;

typedef int bool;
#define false 0
#define true 1

typedef int __mmask8;
typedef int __m256i;

int _mm512_mask_prefetch_i32gather_pd(int, int, void const*, int, int);

__mm512_mask_prefetch_i32gather_pd(__m256i A, __mmask8 B, void const* C,
                                   int const I, int const L) {
  _mm512_mask_prefetch_i32gather_pd(A, B, C, 1, 1);
}
"""
    n_code = normalize_code(code,True)
    print(n_code)
    assert(recover_code(n_code, True) == code)
   #print(recover_code(n_code))