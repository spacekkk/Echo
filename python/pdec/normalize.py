from tree_sitter import Language, Parser
import tree_sitter_c as tsc
from pdec.utils import *

C_LANG = Language(tsc.language())
parser = Parser(C_LANG)
detail_tag = "__Details__:"

type_map = {
 #"comment"               : "comm",
 #"primitive_type"        : "prim",
 #"preproc_arg"           : "parg",
 #"preproc_directive"     : "pdir",
 #"system_lib_string"     : "sys",
  "type_identifier"       : "TY",
  "identifier"            : "ID",
  "number_literal"        : "NL",
  "field_identifier"      : "FI",
  "string_content"        : "SC",
  "escape_sequence"       : "ES",
  "character"             : "CH",
  "statement_identifier"  : "SI"
}

preserved = {"true", "false", "NULL",
             "scalar_t__"}

def normalize_code(code: str) -> str:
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
    type2content = {t: [] for t in type_map}
    for start, end, t in leaves:
        if start > cursor:
            out += code_bytes[cursor:start]
        content_bytes = code_bytes[start:end]
        content_str = content_bytes.decode("utf-8", errors="replace")

        if t == "type_identifier" and "TYPE_" in content_str:
          # Ignore synthesized
            out += content_bytes
        elif t in type_map and not content_str in preserved:
            key = t + ":" + content_str
            if key not in content2name:
                new_name = f"${type_map[t]}{len(type2content[t])}_"
                content2name[key] = new_name
                type2content[t].append(key)
            replacement = content2name[key].encode("utf-8")
            out += replacement
        else:
            out += content_bytes
        cursor = end
    out += code_bytes[cursor:]
    code_part = out.decode("utf-8", errors="replace")
    detail_part = "\n" + detail_tag + "\n"
    for t in type_map:
        for key in type2content[t]:
            name = content2name[key]
            original = key[len(t)+1:]
            detail_part += f"{name} {original} ;\n"
    return code_part + detail_part

def recover_code(n_code: str):
    assert detail_tag in n_code
    lines = n_code.splitlines()
    code, detail_part = n_code.split("\n%s\n"%detail_tag)
    name2content = {}
    for line in detail_part.split(" ;\n"):
        if not line.startswith("$"):
            continue
        name = line.split(" ")[0]
        content = " ".join(line.split(" ")[1:])
        name2content[name] = content
    for name, content in name2content.items():
        code = code.replace(name, content)
    return code


if __name__ == "__main__":
    code = r"""
    #define NULL ((void*)0)
typedef unsigned long size_t;  // Customize by platform.
typedef long intptr_t; typedef unsigned long uintptr_t;
typedef long scalar_t__;  // Either arithmetic or pointer type.
/* By default, we understand bool (as a convenience). */
typedef int bool;
#define false 0
#define true 1

/* Forward declarations */
typedef  struct TYPE_4__   TYPE_1__ ;

/* Type definitions */
struct TYPE_4__ {float size; float position; } ;
typedef  TYPE_1__ LUI_SCROLLBAR ;

/* Variables and functions */
 int /*<<< orphan*/  draw (TYPE_1__*) ; 


void LUI_ScrollBarSet( LUI_SCROLLBAR *scrollbar, float size, float position )
{
   scrollbar->size = size;
   scrollbar->position = position;
   draw( scrollbar );
}
"""

    new_code = normalize_code(code)
    print(new_code)
    code1 = recover_code(new_code)
    assert code == code1
