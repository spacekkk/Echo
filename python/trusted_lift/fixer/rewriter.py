import os
from clang import cindex
import subprocess
import tempfile
import random
from trusted_lift.utils import *
from trusted_lift.metric import edit_dist
from trusted_lift.compiler import Compiler

# Configure this line correctly to your libclang path
cindex.Config.set_library_file("/usr/lib/llvm-14/lib/libclang.so.1")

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
DECL_KINDS = {
    CK.VAR_DECL,
    CK.PARM_DECL,
    CK.FIELD_DECL,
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

class Rewriter:
    def __init__(self, asm:str):
        self.main_path = None
        self.args = get_sys_includes() + ["-std=gnu11"]
        self.gt_asm = asm
    
    def visit(self, node, prefix: str = ""):
        k = node.kind
        do_record = node.location.file and node.location.file.name == self.main_path
        if k == CK.IF_STMT:
            if do_record:
                self.cfg_info.append([prefix + NAME[k], node])
            stmts = [c for c in node.get_children() if c.kind.is_statement()]
            if len(stmts) >= 1:
                self.visit(stmts[0])
            if len(stmts) == 2:
                if do_record:
                    if stmts[1].kind == CK.IF_STMT:
                        prefix = "else "
                    else:
                        prefix = ""
                        self.cfg_info.append([prefix + NAME[k], node])
                self.visit(stmts[1], prefix)
        elif k in CONTROL_FLOW_KINDS:
            if do_record:
                self.cfg_info.append([NAME[k], node])
            for c in node.get_children():
                self.visit(c)
        elif k in DECL_KINDS:
            if do_record:
                self.decl_info.append(node)
            for c in node.get_children():
                self.visit(c)
        else:
            for c in node.get_children():
                self.visit(c)

    def parse(self, code: str):
        self.cfg_info = []
        self.decl_info = []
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
    
    def get_line_range(self, node):
        line_st = node.extent.start.line - 1
        line_end = node.extent.end.line
        return line_st, line_end
        
    def get_node_content(self, node, lines: list):
        # row 
        line_st, line_end = self.get_line_range(node)
        # column
        col_start = node.extent.start.column - 1
        col_end = node.extent.end.column - 1

        ref_lines = lines[line_st: line_end]
        if (line_st == line_end - 1):
            # Single line
            content = ref_lines[0][col_start:col_end]
        else:
            # Mutiple lines
            content = ""
            for idx, line in enumerate(ref_lines):
                if idx == 0:
                    content += line[col_start:] + "\n"
                elif idx == len(ref_lines) - 1:
                    content += line[:col_end]
                else:
                    content += line + "\n"
        return content
    
    def set_content(self, lines:list, line_range:list,
                    rmap: list):
        st, end = line_range
        print("Setting ", line_range)
        front = "\n".join(lines[:st])
        back = "\n".join(lines[end:])
        mid = "\n".join(lines[st:end])
        for content, new_content in rmap:
            mid = mid.replace(content, new_content)
        return front + "\n" + mid + "\n" + back
        

    
    # Mutate the data type of function parameters.
    def mutate_param_dtype(self, code: str):
        self.parse(code)
        params = [x for x in self.decl_info if x.kind == CK.PARM_DECL]
        # Only mutate certain patterns
        def filter(node):
            patterns = [
                ("size_t", ["int"]),
                ("long", ["int"]),
                ("int", ["char"])
                ]
            matches = []
            for src, dsts in patterns:
                if src in node.type.spelling:
                    dst = random.choice(dsts)
                    matches.append([src, dst])
            if len(matches) > 0:
                return node, random.choice(matches)
            return None
        mutate_cands = [filter(x) for x in params]
        filtered = [x for x in mutate_cands if x != None]
        if len(filtered) == 0:
            return None
        # Start rewrite the code
        node, [src, tgt] = random.choice(filtered)
        lines = code.split("\n")
        line_range = self.get_line_range(node)
        content = self.get_node_content(node, lines)
        new_content = content.replace(src, tgt)
        code = self.set_content(lines, line_range, [(content, new_content)])
        return code

    def mutate_condition(self, node, code):
        assert node.kind == CK.IF_STMT
        children = list(node.get_children())
        cond_node = children[0]
        # Only care condition node
        line_range = self.get_line_range(cond_node)
        lines = code.split("\n")
        content = self.get_node_content(cond_node, lines)
        # Patterns
        patterns = [
            ("<=", ["<"])
        ]
        patterns_filtered = [x for x in patterns if x[0] in content]
        src, tgts = random.choice(patterns)
        tgt = random.choice(tgts)
        new_content = content.replace(src, tgt)
        code = self.set_content(lines, line_range, [(content, new_content)])
        return code
    
    def rm_then_block(self, node, code:str):
        assert node.kind == CK.IF_STMT
        line_range = self.get_line_range(node)
        children = list(node.get_children())
        lines = code.split("\n")
        if len(children) == 3:
            else_node = children[2]
            else_range = self.get_line_range(else_node)
            line_range = [line_range[0], else_range[1]]
            new_content = self.get_node_content(else_node, lines)
        else:
            new_content = ""
        content = "\n".join(lines[line_range[0] : line_range[1]])

        code = self.set_content(lines, line_range, [(content, new_content)])
        print(code)
        return code
    
    def rm_loop(self, node, code:str):
        assert node.kind in [CK.FOR_STMT, CK.WHILE_STMT]
        lines = code.split("\n")
        line_range = self.get_line_range(node)
        content = "\n".join(lines[line_range[0] : line_range[1]])
        new_content = ""
        code = self.set_content(lines, line_range, [(content, new_content)])
        return code

    def mutate_if(self, node, code: str):
        functions = [
          # self.mutate_condition,
            self.rm_then_block,
        ]
        func = random.choice(functions)
        print(func)
        return func(node, code)

    def mutate_while(self, node, code: str):
        functions = [
            self.rm_loop,
        ]
        func = random.choice(functions)
        print([x.kind for x in list(node.get_children())])
        return func(node, code)


    
    def get_ast_node(self, row_no: int):
        for _, node in self.cfg_info:
            line_st = node.extent.start.line - 1
            line_end = node.extent.end.line - 1
            if line_st <= row_no and row_no <= line_end:
                return node
        assert 0

    def get_ast_nodes_after(self, row_no: int):
        res = []
        for _, node in self.cfg_info:
            line_st = node.extent.start.line - 1
            line_end = node.extent.end.line - 1
            if line_st >= row_no:
                res.append(node)
        return res
    
    def mutate_node(self, code: str, best_dist: float,
                          node, compiler):
        assert code != None
        new_code = None
        if node.kind == CK.IF_STMT:
            new_code = self.mutate_if(node, code)
        elif node.kind == CK.WHILE_STMT:
            new_code = self.mutate_while(node, code)
        if new_code == None:
            print(node.kind)
            return code, best_dist
        new_asm, error = compiler.apply(new_code)
        assert not error
        new_dist = edit_dist(self.gt_asm, new_asm)
        print(new_dist, best_dist)
        if new_dist < best_dist:
            print("Find new best dist: %f vs %f "%(new_dist, best_dist))
            best_dist = new_dist
            code = new_code
            assert code != None
        return code, best_dist
            

    def apply(self, code: str, best_dist: float,
              compiler: Compiler):
        if best_dist == 0:
            return code
      # # Mutate data types
      # for i in range(10):
      #     self.parse(code)
      #     new_code = self.mutate_param_dtype(code)
      #     if new_code == None:
      #         continue
      #     new_asm, error = compiler.apply(new_code)
      #     if error:
      #         continue
      #     assert not error
      #     new_dist = edit_dist(self.gt_asm, new_asm)
      #     if new_dist < best_dist:
      #         print("Find new best dist: %f vs %f "%(new_dist, best_dist))
      #         best_dist = new_dist
      #         code = new_code

        # Mutate an ast node after the bug location
        for i in range(10):
            self.parse(code)
            row_no = compiler.get_first_non_match_line(code)
            if row_no == None:
                print("CFG repair finished, current edit distance : %f "%new_dist)
                break
            nodes = self.get_ast_nodes_after(row_no)
            node = random.choice(nodes)
            if (node.extent.start.line != 7):
                continue
            print(node.extent.start.line)
            print([node.kind, code.split("\n")[node.extent.start.line - 1]])
            code, best_dist = self.mutate_node(code, best_dist, node, compiler)
            assert code != None
            if code == None:
                continue
            if best_dist == 0:
                break


      # # Mutate according to bug location
      # for i in range(10):
      #     self.parse(code)
      #     row_no = compiler.get_first_non_match_line(code)
      #     if row_no == None:
      #         print("CFG repair finished, current edit distance : %f "%new_dist)
      #         break
      #     print([row_no, code.split("\n")[row_no]])
      #     node = self.get_ast_node(row_no)
      #     code, best_dist = self.mutate_node(code, best_dist, node, compiler)
      #     if best_dist == 0:
      #         break
        print(code)
        return code


