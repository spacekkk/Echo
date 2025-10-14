import os
from clang import cindex
import subprocess
import tempfile
cindex.Config.set_library_file("/usr/lib/x86_64-linux-gnu/libclang-14.so.1")

from clang.cindex import CursorKind as CK

CONTROL_FLOW_KINDS = {
    CK.IF_STMT,
    CK.FOR_STMT,
    CK.WHILE_STMT,
    CK.DO_STMT,
    CK.SWITCH_STMT,
    CK.CASE_STMT,
    CK.DEFAULT_STMT,
    CK.BREAK_STMT,
    CK.CONTINUE_STMT,
    CK.RETURN_STMT,
}

NAME = {
    CK.IF_STMT: "if",
    CK.FOR_STMT: "for",
    CK.WHILE_STMT: "while",
    CK.DO_STMT: "do",
    CK.SWITCH_STMT: "switch",
    CK.CASE_STMT: "case",
    CK.DEFAULT_STMT: "default",
    CK.BREAK_STMT: "break",
    CK.CONTINUE_STMT: "continue",
    CK.RETURN_STMT: "return",
}

def get_sys_includes():
    p = subprocess.run(["clang","-E","-x","c","-","-v"], input="", text=True, capture_output=True)
    src = p.stderr or p.stdout
    lines = src.splitlines()
    res, grab = [], False
    for ln in lines:
        if "search starts here:" in ln:
            grab = True
            continue
        if grab and "End of search list." in ln:
            break
        if grab:
            d = ln.strip()
            if d:
                res.extend(["-I", d])
    return res

class CFGRewriter:
    def __init__(self):
        self.indent = 0
        self.main_path = None
        self.args = get_sys_includes() + ["-std=gnu11"]
        self.info = []
    
    def record(self, s, node):
        self.info.append([s, node])

    def visit(self, node, prefix: str = ""):
        k = node.kind
        do_record = node.location.file and node.location.file.name == self.main_path
        if k == CK.IF_STMT:
            if do_record:
                self.record(prefix + NAME[k], node)
            stmts = [c for c in node.get_children() if c.kind.is_statement()]
            assert len(stmts) <= 2
            if len(stmts) >= 1:
                self.indent += 1
                self.visit(stmts[0])
                self.indent -= 1
            if len(stmts) == 2:
                if do_record:
                    if stmts[1].kind == CK.IF_STMT:
                        prefix = "else "
                    else:
                        prefix = ""
                        self.record("else ", stmts[1])
                        self.indent += 1
                self.visit(stmts[1], prefix)
                self.indent -= 1
        elif k in CONTROL_FLOW_KINDS:
            if do_record:
                self.record(NAME[k], node)
            self.indent += 1
            for c in node.get_children():
                self.visit(c)
            self.indent -= 1
        else:
            for c in node.get_children():
                self.visit(c)

    def parse(self, code: str):
        self.info = []
        with tempfile.NamedTemporaryFile(suffix=".c", delete=False, mode="w") as tmp:
            tmp.write(code)
            self.main_path = tmp.name
        index = cindex.Index.create()
        tu = index.parse(self.main_path, args=self.args)
        self.visit(tu.cursor)
        self.code = code
    
    def get_line_range(self, node):
        rs = node.extent.start.line - 1
        re = node.extent.end.line
        return rs, re


    def show(self):
        code_lines = self.code.split("\n")
        for tup in self.info:
            name, node = tup
            print("-----------------------------------")
            rs = node.extent.start.line - 1
            re = node.extent.end.line
            print("%s : from %d to %d"%(name, rs, re))
            print("\n".join(code_lines[rs:re]))
    
    def remove_early_exit_if(self):
        todo = None
        for idx, tup in enumerate(self.info):
            name, node = tup
            if idx == len(self.info) - 1:
                continue
            if name == "if" and self.info[idx + 1][0] == "return":
                todo = idx
                break
        if todo != None:
            code_lines = self.code.split("\n")
            print(self.info[idx])
            rs, re = self.get_line_range(self.info[idx][1])  
            print("\n".join(code_lines[rs:re]))
            new_lines = code_lines[:rs] + code_lines[re:]
            return "\n".join(new_lines)
        return None

