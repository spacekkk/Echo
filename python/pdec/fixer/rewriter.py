import os
import time
#from clang import cindex
#import subprocess
#import tempfile
#import random
#from pdec.utils import *
#from pdec.metric import edit_dist
#from pdec.compiler import Compiler
#
## Configure this line correctly to your libclang path
#cindex.Config.set_library_file("/lustre/S/bijun/work/super/llvm-project/build/lib/libclang.so")
#
#from clang.cindex import CursorKind as CK
#
#CONTROL_FLOW_KINDS = {
#    CK.IF_STMT,
#    CK.FOR_STMT,
#    CK.WHILE_STMT,
#    CK.DO_STMT,
#    CK.SWITCH_STMT,
#    CK.CASE_STMT,
#    CK.DEFAULT_STMT,
#    CK.BREAK_STMT,
#    CK.CONTINUE_STMT,
#    CK.RETURN_STMT,
#}
#DECL_KINDS = {
#    CK.VAR_DECL,
#    CK.PARM_DECL,
#    CK.FIELD_DECL,
#}
#
#NAME = {
#    CK.IF_STMT: "if",
#    CK.FOR_STMT: "for",
#    CK.WHILE_STMT: "while",
#    CK.DO_STMT: "do",
#    CK.SWITCH_STMT: "switch",
#    CK.CASE_STMT: "case",
#    CK.DEFAULT_STMT: "default",
#    CK.BREAK_STMT: "break",
#    CK.CONTINUE_STMT: "continue",
#    CK.RETURN_STMT: "return",
#}
#DTYPE_PATTERNS = [
#    ("size_t", ["int"]),
#    ("long", ["int"]),
#    ("void *", ["char *"]),
#  # ("int", ["char"])
#    ]
#
#def get_sys_includes():
#    p = subprocess.run(["clang","-E","-x","c","-","-v"], input="", text=True, capture_output=True)
#    src = p.stderr or p.stdout
#    lines = src.splitlines()
#    res, grab = [], False
#    for ln in lines:
#        if "search starts here:" in ln:
#            grab = True
#            continue
#        if grab and "End of search list." in ln:
#            break
#        if grab:
#            d = ln.strip()
#            if d:
#                res.extend(["-I", d])
#    return res
#
#class Rewriter:
#    def __init__(self, asm:str):
#        self.main_path = None
#        self.args = get_sys_includes() + ["-std=gnu11"]
#        self.gt_asm = asm
#    
#    def visit(self, node, prefix: str = ""):
#        k = node.kind
#        do_record = node.location.file and node.location.file.name == self.main_path
#        if node.location.file and str(node.location.file).endswith(".h"):
#            return
#        if k == CK.IF_STMT:
#            if do_record:
#                self.cfg_info.append([prefix + NAME[k], node])
#            stmts = [c for c in node.get_children() if c.kind.is_statement()]
#            if len(stmts) >= 1:
#                self.visit(stmts[0])
#            if len(stmts) == 2:
#                if do_record:
#                    if stmts[1].kind == CK.IF_STMT:
#                        prefix = "else "
#                    else:
#                        prefix = ""
#                        self.cfg_info.append([prefix + NAME[k], node])
#                self.visit(stmts[1], prefix)
#        elif k in CONTROL_FLOW_KINDS:
#            if do_record:
#                self.cfg_info.append([NAME[k], node])
#            for c in node.get_children():
#                self.visit(c)
#        elif k in DECL_KINDS:
#            if do_record:
#                self.decl_info.append(node)
#            for c in node.get_children():
#                self.visit(c)
#        elif k == CK.FUNCTION_DECL:
#            self.func_decl = node
#            for c in node.get_children():
#                self.visit(c)
#        else:
#            for c in node.get_children():
#                self.visit(c)
#
#    def parse(self, code: str):
#        self.cfg_info = []
#        self.decl_info = []
#        with tempfile.NamedTemporaryFile(suffix=".c", delete=False, mode="w") as tmp:
#            tmp.write(code)
#            self.main_path = tmp.name
#        index = cindex.Index.create()
#        tu = index.parse(self.main_path, args=self.args)
#        self.visit(tu.cursor)
#        self.code = code
#    
#    def get_line_range(self, node):
#        rs = node.extent.start.line - 1
#        re = node.extent.end.line
#        return rs, re
#
#    def get_nodes_line_range(self, nodes:list):
#        rs, re = self.get_line_range(nodes[0])
#        for node in nodes[1:]:
#            trs, tre = self.get_line_range(node)
#            if trs < rs:
#                rs = trs
#            if tre > re:
#                re = tre
#        return rs, re
#
#    def show(self):
#        code_lines = self.code.split("\n")
#        for tup in self.info:
#            name, node = tup
#            print("-----------------------------------")
#            rs = node.extent.start.line - 1
#            re = node.extent.end.line
#            print("%s : from %d to %d"%(name, rs, re))
#            print("\n".join(code_lines[rs:re]))
#    
#    def get_line_range(self, node):
#        line_st = node.extent.start.line - 1
#        line_end = node.extent.end.line
#        return line_st, line_end
#    
#    def get_content(self, row_range, col_range, lines):
#        line_st, line_end = row_range
#        col_start, col_end = col_range
#        ref_lines = lines[line_st: line_end]
#        if (line_st == line_end - 1):
#            # Single line
#            content = ref_lines[0][col_start:col_end]
#        else:
#            # Mutiple lines
#            content = ""
#            for idx, line in enumerate(ref_lines):
#                if idx == 0:
#                    content += line[col_start:] + "\n"
#                elif idx == len(ref_lines) - 1:
#                    content += line[:col_end]
#                else:
#                    content += line + "\n"
#        return content
#        
#    def get_node_content(self, node, lines: list):
#        # row 
#        row_range = self.get_line_range(node)
#        # column
#        col_start = node.extent.start.column - 1
#        col_end = node.extent.end.column - 1
#
#        return self.get_content(row_range, [col_start, col_end], lines)
#    
#    def get_nodes_conent(self, nodes: list, lines:list):
#        line_st, line_end = self.get_line_range(nodes[0])
#        col_st = nodes[0].extent.start.column - 1
#        col_end = nodes[0].extent.end.column - 1
#        width = 100000
#        st = line_st * width + col_st
#        ed = line_end * width + col_end
#
#        for node in nodes[1:]:
#            lst, lend = self.get_line_range(node)
#            cst = node.extent.start.column - 1
#            cend = node.extent.end.column - 1
#            new_st = lst * width + cst
#            new_ed = lend * width + cend
#            if new_st < st:
#                line_st = lst
#                col_st = cst
#                st = new_st
#            if new_ed > ed:
#                line_end = lend
#                col_end = cend
#                ed = new_ed
#        return self.get_content([line_st, line_end], [col_st, col_end], lines)
#    
#    def get_random_node(self, kind):
#        nodes = [x[1] for x in self.cfg_info]
#        nodes_filtered = [x for x in nodes if x.kind == kind]
#        if len(nodes_filtered) == 0:
#            return None
#        return random.choice(nodes_filtered)
#    
#    def set_content(self, lines:list, line_range:list,
#                    rmap: list):
#        st, end = line_range
#        front = "\n".join(lines[:st])
#        back = "\n".join(lines[end:])
#        mid = "\n".join(lines[st:end])
#        for content, new_content in rmap:
#            mid = mid.replace(content, new_content)
#        return front + "\n" + mid + "\n" + back
#        
#
#    def mutate_dtype_all(self, code: str):
#        cands = [x for x in DTYPE_PATTERNS if x[0] in code]
#        if cands == []:
#            return None
#        src, dsts = random.choice(cands)
#        dst = random.choice(dsts)
#        return code.replace(src, dst)
#
#
#    def mutate_dtype_single(self, code: str):
#        self.parse(code)
#        params = [x for x in self.decl_info]
#        def filter(node):
#            matches = []
#            for src, dsts in DTYPE_PATTERNS:
#                if src in node.type.spelling:
#                    dst = random.choice(dsts)
#                    matches.append([src, dst])
#            if len(matches) > 0:
#                return node, random.choice(matches)
#            return None
#        mutate_cands = [filter(x) for x in params]
#        filtered = [x for x in mutate_cands if x != None]
#        if len(filtered) == 0:
#            return None
#        # Start rewrite the code
#        node, [src, tgt] = random.choice(filtered)
#        lines = code.split("\n")
#        line_range = self.get_line_range(node)
#        content = self.get_node_content(node, lines)
#        new_content = content.replace(src, tgt)
#        code = self.set_content(lines, line_range, [(content, new_content)])
#        return code
#
#    def mutate_condition(self, node, code):
#        assert node.kind == CK.IF_STMT
#        children = list(node.get_children())
#        cond_node = children[0]
#        # Only care condition node
#        line_range = self.get_line_range(cond_node)
#        lines = code.split("\n")
#        content = self.get_node_content(cond_node, lines)
#        # Patterns
#        patterns = [
#            ("<=", ["<"])
#        ]
#        patterns_filtered = [x for x in patterns if x[0] in content]
#        src, tgts = random.choice(patterns)
#        tgt = random.choice(tgts)
#        new_content = content.replace(src, tgt)
#        code = self.set_content(lines, line_range, [(content, new_content)])
#        return code
#    
#    def rm_then_block(self, node, code:str):
#        assert node.kind == CK.IF_STMT
#        line_range = self.get_line_range(node)
#        children = list(node.get_children())
#        lines = code.split("\n")
#        if len(children) == 3:
#            else_node = children[2]
#            else_range = self.get_line_range(else_node)
#            line_range = [line_range[0], else_range[1]]
#            new_content = self.get_node_content(else_node, lines)
#        else:
#            new_content = ""
#        content = "\n".join(lines[line_range[0] : line_range[1]])
#        code = self.set_content(lines, line_range, [(content, new_content)])
#        return code
#    
#    def rm_loop(self, node, code:str):
#        assert node.kind in [CK.FOR_STMT, CK.WHILE_STMT]
#        lines = code.split("\n")
#        line_range = self.get_line_range(node)
#        content = "\n".join(lines[line_range[0] : line_range[1]])
#        new_content = ""
#        code = self.set_content(lines, line_range, [(content, new_content)])
#        return code
#
#    def mutate_if(self, node, code: str):
#        functions = [
#            self.mutate_condition,
#            self.rm_then_block,
#        ]
#        func = random.choice(functions)
#        return func(node, code)
#
#    def mutate_while(self, node, code: str):
#        functions = [
#            self.rm_loop,
#        ]
#        func = random.choice(functions)
#        return func(node, code)
#
#    def get_ast_node(self, row_no: int):
#        for _, node in self.cfg_info:
#            line_st = node.extent.start.line - 1
#            line_end = node.extent.end.line - 1
#            if line_st <= row_no and row_no <= line_end + 1:
#                return node
#        assert 0
#
#    def get_ast_nodes_after(self, row_no: int):
#        res = []
#        for _, node in self.cfg_info:
#            line_st = node.extent.start.line - 1
#            line_end = node.extent.end.line - 1
#            if line_st >= row_no:
#                res.append(node)
#        return res
#
#    def mutate_dtype(self, code:str):
#        self.parse(code)
#        functions = [
#            self.mutate_dtype_single,
#            self.mutate_dtype_all,
#        ]
#        func = random.choice(functions)
#        code = func(code)
#        self.check_rewrite(code)
#        return code
#
#    def mutate_node(self, code: str):
#        if self.structure_repaired:
#            return code
#        self.parse(code)
#        row_no = self.compiler.get_first_non_match_line(code)
#        if row_no == None:
#            self.structure_repaired = True
#            print("Structure_repaired")
#            return code
#      # print("<<<< Bug Loc: ", row_no)
#      # print("<<<< Line   : ", code.split("\n")[row_no])
#        nodes = self.get_ast_nodes_after(row_no)
#        if len(nodes) == 0:
#            return code
#        nodes = [x for x in nodes if x.kind in {CK.IF_STMT, CK.WHILE_STMT, CK.FOR_STMT}]
#        if len(nodes) == 0:
#            return code
#        node = random.choice(nodes)
#
#        if node.kind == CK.IF_STMT:
#            code = self.mutate_if(node, code)
#            self.check_rewrite(code)
#        return code
#    
#    def mutate_node_random(self, code: str):
#        node = self.get_random_node(CK.IF_STMT)
#        if not node:
#            return code
#        code = self.rm_then_block(node, self.best_code)
#        self.check_rewrite(code)
#        return code
#
#    
#    def mutate_param_orders(self, code: str):
#        if not self.structure_repaired:
#            return
#        self.parse(code)
#        lines = code.split("\n")
#        args = []
#        for arg in self.func_decl.get_arguments():
#            args.append(arg)
#        line_range = self.get_nodes_line_range(args)
#        content = self.get_nodes_conent(args, lines)
#        random.shuffle(args)
#        new_content = ", ".join([self.get_node_content(x, lines) for x in args])
#        code = self.set_content(lines, line_range, [(content, new_content)])
#        self.check_rewrite(code)
#        return code
#            
#    def check_rewrite(self, code:str):
#        if code == None:
#            return
#        new_asm, error = self.compiler.apply(code)
#        if error:
#            return
#        new_dist = edit_dist(self.gt_asm, new_asm)
#        if new_dist < self.best_dist:
#            print("Find new best dist: %f vs %f "%(new_dist, self.best_dist))
#            self.best_dist = new_dist
#            self.best_code = code
#        return
#
#    def apply(self, code: str, best_dist: float, compiler: Compiler):
#        self.best_dist = best_dist
#        self.best_code = code
#        self.structure_repaired = False
#        self.compiler = compiler
#
#        if best_dist == 0:
#            return
#        
#        #------- Stucture-altering mutations
#        for i in range(10):
#            # Mutate data types
#            self.mutate_dtype(self.best_code)
#            # Randomly mutate nodes
#            self.mutate_node_random(self.best_code)
#            # Mutate an ast node after the bug location
#            self.mutate_node(self.best_code)
#
#
#        #------- Structure-preserving mutations 
#        # 1. Function Parameter reordering
#        for i in range(10):
#            self.mutate_param_orders(self.best_code)
#
#        print(self.best_code)
#
#
#