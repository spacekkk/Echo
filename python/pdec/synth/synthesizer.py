import random
import re
from collections import defaultdict
from clang import cindex

try:
    cindex.Config.set_library_file("/usr/lib/llvm-14/lib/libclang.so.1")
except:
    try:
        cindex.Config.set_library_file("../../scripts/cc/clang/14/lib/libclang.so")
    except Exception as ex:
        print(ex)
        print("Please set proper libclang.so path")


class Synthesizer:
    def __init__(self):
        # Common parser state
        self.main_file_name = "tmp.c"
        self.parse_cache = {}

        # Optional analysis state
        self.scope_var_types = {}
        self.scope_vars_by_type = defaultdict(list)

        # Global dedup cache
        self.tried = set()

        # Donor constants
        self.donor_constants = defaultdict(set)
        self.donor_constants_by_cat = defaultdict(set)

        # Rewrite rules for if conditions
        self.if_cond_rules = []
        self._register_if_cond_rules()

        # Allowed constant categories
        self.allowed_const_categories = {
            "size",
            "assign_rhs",
            "condition",
            "other",
        }

        # Public mutation registry
        self.mutators = {
            "shuffle_inblock": self.shuffle_inblock,
            "if_structure_mutation": self.if_structure_mutation,
            "if_condition_mutation": self.if_condition_mutation,
            "mutate_constant": self.mutate_constant,
        }

    def reset_tried(self):
        # Clear global mutation history
        self.tried.clear()

    def parse(self, code):
        tu = self.parse_cache.get(code)
        if tu is not None:
            return tu
        # Parse C code into a translation unit
        index = cindex.Index.create()
        tu = index.parse(
            self.main_file_name,
            args=["-std=c11"],
            unsaved_files=[(self.main_file_name, code)],
        )
        return tu        

    def in_main_file(self, node):
        # Check whether a node belongs to the main file
        try:
            return (
                node.location.file is not None
                and node.location.file.name == self.main_file_name
            )
        except Exception:
            return False

    def compile_ok(self, code):
        # Check whether the code parses without errors
        tu = self.parse(code)
        for d in tu.diagnostics:
            if d.severity >= d.Error:
                return False
        return True

    def _text(self, src, node):
        # Get source text of a node
        return src[node.extent.start.offset:node.extent.end.offset]

    def _replace(self, src, node, new_text):
        # Replace a node with new text
        s = node.extent.start.offset
        e = node.extent.end.offset
        return src[:s] + new_text + src[e:]

    def _children(self, node):
        # Get direct children in the main file
        return [c for c in node.get_children() if self.in_main_file(c)]

    def _collect_nodes(self, root, pred):
        # Collect all nodes satisfying a predicate
        out = []

        def visit(node):
            if pred(node):
                out.append(node)
            for child in node.get_children():
                visit(child)

        visit(root)
        return out

    def _try_candidates(self, code, candidates, apply_fn, max_tries):
        # Try random candidates until one compiles
        if not candidates:
            return code

        self.tried.add(code)
        tries = 0

        while tries < max_tries:
            cand = random.choice(candidates)
            tries += 1

            try:
                new_code = apply_fn(cand)
            except Exception:
                continue

            if not new_code or new_code in self.tried:
                continue

            self.tried.add(new_code)

            if self.compile_ok(new_code):
                return new_code

        return code

    def _binary_info(self, src, node):
        # Extract lhs, rhs, and operator from a binary expression
        if node.kind != cindex.CursorKind.BINARY_OPERATOR:
            return None

        children = self._children(node)
        if len(children) != 2:
            return None

        lhs, rhs = children
        mid = src[lhs.extent.end.offset:rhs.extent.start.offset]
        m = re.search(
            r"<<=|>>=|\+=|-=|\*=|/=|%=|&=|\|=|\^=|<<|>>|\|\||&&|==|!=|<=|>=|=|<|>|\+|-|\*|/|%|&|\||\^",
            mid,
        )
        if not m:
            return None

        return {
            "lhs": lhs,
            "rhs": rhs,
            "op": m.group(0),
            "lhs_text": self._text(src, lhs).strip(),
            "rhs_text": self._text(src, rhs).strip(),
        }

    def _flatten_logical(self, src, node, op):
        # Flatten a logical chain with the same operator
        info = self._binary_info(src, node)
        if info is None or info["op"] != op:
            return [node]
        return (
            self._flatten_logical(src, info["lhs"], op)
            + self._flatten_logical(src, info["rhs"], op)
        )

    def _rebuild_chain(self, parts, op):
        # Rebuild a logical chain from text parts
        if not parts:
            return None
        s = parts[0]
        for p in parts[1:]:
            s = f"({s}) {op} ({p})"
        return s

    def _negate_cond(self, text):
        # Negate a condition string
        return f"!({text.strip()})"

    def _if_conditions(self, tu):
        # Collect condition nodes of all if statements
        conds = []

        def is_if(node):
            return (
                node.kind == cindex.CursorKind.IF_STMT
                and self.in_main_file(node)
            )

        for if_node in self._collect_nodes(tu.cursor, is_if):
            children = self._children(if_node)
            if children:
                conds.append(children[0])

        return conds

    def _const_key(self, node):
        # Map literal node kind to a coarse constant class
        kind = node.kind
        if kind == cindex.CursorKind.INTEGER_LITERAL:
            return "int"
        if kind == cindex.CursorKind.FLOATING_LITERAL:
            return "float"
        if kind == cindex.CursorKind.CHARACTER_LITERAL:
            return "char"
        if kind == cindex.CursorKind.STRING_LITERAL:
            return "string"
        return None

    def _extract_literal_text(self, src, node):
        # Extract literal source text
        text = self._text(src, node).strip()
        return text if text else None

    def _collect_constant_nodes(self, root):
        # Collect literal nodes in the main file
        const_kinds = {
            cindex.CursorKind.INTEGER_LITERAL,
            cindex.CursorKind.FLOATING_LITERAL,
            cindex.CursorKind.CHARACTER_LITERAL,
            cindex.CursorKind.STRING_LITERAL,
        }
        return self._collect_nodes(
            root,
            lambda node: self.in_main_file(node) and node.kind in const_kinds,
        )

    def _build_parent_map(self, root):
        # Build child -> parent mapping
        parent = {}

        def visit(node):
            for child in node.get_children():
                parent[child.hash] = node
                visit(child)

        visit(root)
        return parent

    def _node_within(self, inner, outer):
        # Check whether inner extent is within outer extent
        return (
            inner.extent.start.offset >= outer.extent.start.offset
            and inner.extent.end.offset <= outer.extent.end.offset
        )

    def _is_size_context(self, src, node, parent_map):
        # Check whether a literal is used in size-like context
        cur = node

        while cur is not None:
            p = parent_map.get(cur.hash)
            if p is None:
                break

            if p.kind == cindex.CursorKind.VAR_DECL:
                text = self._text(src, p)
                lit = self._text(src, node).strip()
                if lit and f"[{lit}]" in text.replace(" ", ""):
                    return True

            if p.kind == cindex.CursorKind.CALL_EXPR:
                text = self._text(src, p)
                if (
                    "malloc" in text
                    or "calloc" in text
                    or "realloc" in text
                    or "sizeof" in text
                ):
                    return True

            cur = p

        return False

    def _is_condition_context(self, node, parent_map):
        # Check whether a literal is inside condition syntax
        cur = node

        while cur is not None:
            p = parent_map.get(cur.hash)
            if p is None:
                break

            if p.kind in {
                cindex.CursorKind.IF_STMT,
                cindex.CursorKind.WHILE_STMT,
                cindex.CursorKind.DO_STMT,
                cindex.CursorKind.FOR_STMT,
                cindex.CursorKind.CONDITIONAL_OPERATOR,
            }:
                return True

            cur = p

        return False

    def _const_category(self, src, node, parent_map):
        # Classify a constant into a coarse category
        if self._is_size_context(src, node, parent_map):
            return "size"

        if self._is_condition_context(node, parent_map):
            return "condition"

        cur = node
        while cur is not None:
            p = parent_map.get(cur.hash)
            if p is None:
                break

            if p.kind == cindex.CursorKind.BINARY_OPERATOR:
                info = self._binary_info(src, p)
                if info is not None:
                    op = info["op"]

                    if op in {
                        "=",
                        "+=",
                        "-=",
                        "*=",
                        "/=",
                        "%=",
                        "<<=",
                        ">>=",
                        "&=",
                        "|=",
                        "^=",
                    }:
                        if self._node_within(node, info["rhs"]):
                            return "assign_rhs"

                    if op in {"==", "!=", "<", ">", "<=", ">="}:
                        return "condition"

            cur = p

        return "other"

    def _register_if_cond_rules(self):
        # Register rewrite rules for if conditions.
        # Some are equivalent and some are intentionally non-equivalent.

        cmp_swap = {
            "==": "==",
            "!=": "!=",
            "<": ">",
            ">": "<",
            "<=": ">=",
            ">=": "<=",
            "&&": "&&",
            "||": "||",
        }

        cmp_mutations = {
            ">": ["<", "<=", ">=", "==", "!="],
            "<": [">", ">=", "<=", "==", "!="],
            ">=": ["<", "<=", ">", "==", "!="],
            "<=": [">", ">=", "<", "==", "!="],
            "==": ["!=", ">", "<", ">=", "<="],
            "!=": ["==", ">", "<", ">=", "<="],
        }

        def match_swap_operands(src, node):
            # Match swappable binary expressions
            info = self._binary_info(src, node)
            return info is not None and info["op"] in cmp_swap

        def apply_swap_operands(src, node):
            # Swap operands and flip comparison if needed
            info = self._binary_info(src, node)
            new_op = cmp_swap[info["op"]]
            return f"({info['rhs_text']}) {new_op} ({info['lhs_text']})"

        def match_swap_chain(src, node):
            # Match logical chains with at least two terms
            info = self._binary_info(src, node)
            if info is None or info["op"] not in ("||", "&&"):
                return False
            items = self._flatten_logical(src, node, info["op"])
            return len(items) >= 2

        def apply_swap_chain(src, node):
            # Swap two random terms in a logical chain
            info = self._binary_info(src, node)
            op = info["op"]
            items = self._flatten_logical(src, node, op)
            parts = [self._text(src, x).strip() for x in items]

            if len(parts) < 2:
                return None

            i, j = random.sample(range(len(parts)), 2)
            parts[i], parts[j] = parts[j], parts[i]
            return self._rebuild_chain(parts, op)

        def match_cmp_operator_mutation(src, node):
            # Match comparison operators for non-equivalent mutation
            info = self._binary_info(src, node)
            return info is not None and info["op"] in cmp_mutations

        def apply_cmp_operator_mutation(src, node):
            # Replace a comparison operator with a different one
            info = self._binary_info(src, node)
            new_op = random.choice(cmp_mutations[info["op"]])
            return f"({info['lhs_text']}) {new_op} ({info['rhs_text']})"

        self.if_cond_rules.append({
            "name": "swap_operands",
            "equivalent": True,
            "match": match_swap_operands,
            "apply": apply_swap_operands,
        })
        self.if_cond_rules.append({
            "name": "swap_chain_terms",
            "equivalent": True,
            "match": match_swap_chain,
            "apply": apply_swap_chain,
        })
        self.if_cond_rules.append({
            "name": "mutate_comparison_operator",
            "equivalent": False,
            "match": match_cmp_operator_mutation,
            "apply": apply_cmp_operator_mutation,
        })

    def _is_loop_stmt(self, node):
        return node.kind in {
            cindex.CursorKind.FOR_STMT,
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.DO_STMT,
        }

    def _find_enclosing_loop(self, node, parent_map):
        cur = node
        while cur is not None:
            p = parent_map.get(cur.hash)
            if p is None:
                return None
            if self._is_loop_stmt(p):
                return p
            cur = p
        return None

    def _then_guaranteed_continue(self, node):
        # Return True iff this subtree always ends by continue.
        if node.kind == cindex.CursorKind.CONTINUE_STMT:
            return True

        if node.kind == cindex.CursorKind.COMPOUND_STMT:
            children = self._children(node)
            if not children:
                return False
            return self._then_guaranteed_continue(children[-1])

        if node.kind == cindex.CursorKind.IF_STMT:
            kids = self._children(node)
            if len(kids) < 3:
                return False
            then_node = kids[1]
            else_node = kids[2]
            return (
                self._then_guaranteed_continue(then_node)
                and self._then_guaranteed_continue(else_node)
            )

        return False

    def _line_bounds(self, src, pos):
        # Return [l, r) for the whole line containing pos, including trailing '\n' if present.
        l = src.rfind("\n", 0, pos) + 1
        r = src.find("\n", pos)
        if r == -1:
            r = len(src)
        else:
            r += 1
        return l, r

    def _block_close_brace_offset(self, src, compound_node):
        # Return the offset of the closing brace '}' of a COMPOUND_STMT.
        text = self._text(src, compound_node)
        rel = text.rfind("}")
        if rel == -1:
            return compound_node.extent.end.offset
        return compound_node.extent.start.offset + rel

    def _strip_trailing_continue_text(self, src, node):
        # Remove the terminal continue by deleting its whole line.
        if node.kind == cindex.CursorKind.CONTINUE_STMT:
            l, r = self._line_bounds(src, node.extent.start.offset)
            return src[:l] + src[r:]

        if node.kind == cindex.CursorKind.COMPOUND_STMT:
            children = self._children(node)
            if not children:
                return self._text(src, node)

            last = children[-1]
            if not self._then_guaranteed_continue(last):
                return None

            if last.kind == cindex.CursorKind.CONTINUE_STMT:
                whole = self._text(src, node)
                base = node.extent.start.offset
                rel_l, rel_r = self._line_bounds(src, last.extent.start.offset)
                rel_l -= base
                rel_r -= base
                return whole[:rel_l] + whole[rel_r:]

            last_s = last.extent.start.offset
            last_e = last.extent.end.offset
            block_s = node.extent.start.offset
            block_e = node.extent.end.offset

            new_last = self._strip_trailing_continue_text(src, last)
            if new_last is None:
                return None

            return src[block_s:last_s] + new_last + src[last_e:block_e]

        if node.kind == cindex.CursorKind.IF_STMT:
            kids = self._children(node)
            if len(kids) < 3:
                return None

            then_node = kids[1]
            else_node = kids[2]

            new_then = self._strip_trailing_continue_text(src, then_node)
            new_else = self._strip_trailing_continue_text(src, else_node)
            if new_then is None or new_else is None:
                return None

            then_s = then_node.extent.start.offset
            then_e = then_node.extent.end.offset
            else_s = else_node.extent.start.offset
            else_e = else_node.extent.end.offset
            node_s = node.extent.start.offset
            node_e = node.extent.end.offset

            return (
                src[node_s:then_s]
                + new_then
                + src[then_e:else_s]
                + new_else
                + src[else_e:node_e]
            )

        return None

    def analyze_donors(self, preds):
        # Extract constants from donor programs
        self.donor_constants.clear()
        self.donor_constants_by_cat.clear()

        if not preds:
            return

        for pred in preds:
            if not pred or not isinstance(pred, str):
                continue

            try:
                tu = self.parse(pred)
            except Exception:
                continue

            parent_map = self._build_parent_map(tu.cursor)

            for node in self._collect_constant_nodes(tu.cursor):
                key = self._const_key(node)
                if key is None:
                    continue

                text = self._extract_literal_text(pred, node)
                if text is None:
                    continue

                self.donor_constants[key].add(text)
                self.donor_constants["all"].add(text)

                cat = self._const_category(pred, node, parent_map)
                self.donor_constants_by_cat[cat].add(text)

    def shuffle_inblock(self, code, max_tries=20):
        # Shuffle a contiguous run of simple statements inside compound blocks.
        # Recursively search all compound statements, and only shuffle eligible
        # contiguous direct-child runs.

        tu = self.parse(code)
        self.parse_cache[code] = tu
        src = code
        candidates = []

        forbidden_kinds = {
            cindex.CursorKind.IF_STMT,
            cindex.CursorKind.FOR_STMT,
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.DO_STMT,
            cindex.CursorKind.SWITCH_STMT,
            cindex.CursorKind.CASE_STMT,
            cindex.CursorKind.DEFAULT_STMT,
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
            cindex.CursorKind.RETURN_STMT,
            cindex.CursorKind.GOTO_STMT,
            cindex.CursorKind.LABEL_STMT,
        }

        def is_shufflable_stmt(stmt):
            # Conservative filter: exclude control-flow/jump/label/decl statements.
            return self.in_main_file(stmt) and stmt.kind not in forbidden_kinds

        def collect_runs(stmts):
            # Return runs as half-open index ranges [l, r)
            runs = []
            start = None

            for i, stmt in enumerate(stmts):
                if is_shufflable_stmt(stmt):
                    if start is None:
                        start = i
                else:
                    if start is not None and i - start >= 2:
                        runs.append((start, i))
                    start = None

            if start is not None and len(stmts) - start >= 2:
                runs.append((start, len(stmts)))

            return runs

        def visit(node):
            # Do not stop recursion at nodes outside the main file, because
            # the root TRANSLATION_UNIT itself is usually not in the main file.
            if node.kind == cindex.CursorKind.COMPOUND_STMT and self.in_main_file(node):
                stmts = self._children(node)
                if len(stmts) >= 2:
                    for l, r in collect_runs(stmts):
                        candidates.append((node, stmts, l, r))

            for child in node.get_children():
                visit(child)

        visit(tu.cursor)

        def apply(cand):
            # Reorder one contiguous run inside its parent block, preserving
            # original separators by slicing source from each stmt start to the
            # next sibling stmt start (or to the run end for the last one).
            block, stmts, l, r = cand

            run_pieces = []
            for i in range(l, r):
                piece_start = stmts[i].extent.start.offset

                if i + 1 < len(stmts):
                    piece_end = stmts[i + 1].extent.start.offset
                else:
                    # Last direct child in block: keep only up to stmt end,
                    # so we do not eat the closing brace.
                    piece_end = stmts[i].extent.end.offset

                run_pieces.append(src[piece_start:piece_end])

            shuffled = run_pieces[:]
            random.shuffle(shuffled)
            if shuffled == run_pieces:
                return None

            region_start = stmts[l].extent.start.offset
            if r < len(stmts):
                region_end = stmts[r].extent.start.offset
            else:
                region_end = stmts[r - 1].extent.end.offset

            new_region = "".join(shuffled)
            return src[:region_start] + new_region + src[region_end:]

        return self._try_candidates(code, candidates, apply, max_tries)

    def if_structure_mutation(self, code, max_tries=20):
        # Unified if-structure mutation:
        # 1) swap existing if/else branches
        # 2) transform:
        #       if (cond) { A; continue; }
        #       B;
        #    into:
        #       if (cond) { A; } else { B; }

        tu = self.parse(code)
        self.parse_cache[code] = tu
        src = code
        candidates = []
        parent_map = self._build_parent_map(tu.cursor)

        def collect_candidates_in_block(block):
            stmts = self._children(block)
            n = len(stmts)

            for i, stmt in enumerate(stmts):
                if stmt.kind != cindex.CursorKind.IF_STMT or not self.in_main_file(stmt):
                    continue

                kids = self._children(stmt)

                # Case 1: existing if-else => swap branches
                if len(kids) >= 3:
                    cond, then, else_node = kids[:3]
                    candidates.append(("swap_if_else", stmt, cond, then, else_node))
                    continue

                # Case 2: if (...) then-guaranteed-continue ; tail... => add else with tail
                if len(kids) < 2:
                    continue

                cond, then = kids[:2]

                # must be inside a loop
                if self._find_enclosing_loop(stmt, parent_map) is None:
                    continue

                # then must always end in continue
                if not self._then_guaranteed_continue(then):
                    continue

                # must have following statements in the same block
                if i + 1 >= n:
                    continue

                tail = stmts[i + 1:]
                candidates.append(("continue_to_else", block, stmt, cond, then, tail))

        def visit(node):
            if node.kind == cindex.CursorKind.COMPOUND_STMT and self.in_main_file(node):
                collect_candidates_in_block(node)

            for child in node.get_children():
                visit(child)

        visit(tu.cursor)

        def apply(cand):
            kind = cand[0]

            if kind == "swap_if_else":
                _, node, cond1, then1, else_node = cand

                node_s = node.extent.start.offset
                node_e = node.extent.end.offset
                cond1_s = cond1.extent.start.offset
                cond1_e = cond1.extent.end.offset
                then1_s = then1.extent.start.offset
                then1_e = then1.extent.end.offset
                else_s = else_node.extent.start.offset
                else_e = else_node.extent.end.offset

                cond1_text = self._text(src, cond1)
                then1_text = self._text(src, then1)
                else_text = self._text(src, else_node)

                if else_node.kind == cindex.CursorKind.IF_STMT:
                    inner = self._children(else_node)
                    if len(inner) < 2:
                        return None

                    cond2, then2 = inner[:2]
                    cond2_text = self._text(src, cond2)
                    then2_text = self._text(src, then2)

                    cond2_s = cond2.extent.start.offset
                    cond2_e = cond2.extent.end.offset
                    then2_s = then2.extent.start.offset
                    then2_e = then2.extent.end.offset

                    tail2 = src[then2_e:else_e]

                    new_stmt = (
                        src[node_s:cond1_s]
                        + cond2_text
                        + src[cond1_e:then1_s]
                        + then2_text
                        + src[then1_e:else_s]
                        + src[else_s:cond2_s]
                        + cond1_text
                        + src[cond2_e:then2_s]
                        + then1_text
                        + tail2
                    )
                else:
                    new_stmt = (
                        src[node_s:cond1_s]
                        + self._negate_cond(cond1_text)
                        + src[cond1_e:then1_s]
                        + else_text
                        + src[then1_e:else_s]
                        + then1_text
                    )

                return src[:node_s] + new_stmt + src[node_e:]

            if kind == "continue_to_else":
                _, block, if_node, cond, then, tail = cand

                if_s = if_node.extent.start.offset
                if_e = if_node.extent.end.offset

                then_s = then.extent.start.offset
                then_e = then.extent.end.offset

                new_then = self._strip_trailing_continue_text(src, then)
                if new_then is None:
                    return None

                tail_line_start, _ = self._line_bounds(src, tail[0].extent.start.offset)
                tail_end = self._block_close_brace_offset(src, block)
                tail_text = src[tail_line_start:tail_end].rstrip()

                rebuilt_if = (
                    src[if_s:then_s]
                    + new_then
                    + src[then_e:if_e]
                    + " else {\n"
                    + tail_text
                    + "\n}"
                )

                return src[:if_s] + rebuilt_if + src[tail_end:]

            return None

        return self._try_candidates(code, candidates, apply, max_tries)

    def swap_if_else(self, code, max_tries=20):
        # Backward-compatible alias
        return self.if_structure_mutation(code, max_tries=max_tries)

    def if_condition_mutation(self, code, max_tries=30, allow_non_equivalent=True):
        tu = self.parse(code)
        self.parse_cache[code] = tu
        src = code
        candidates = []

        for cond in self._if_conditions(tu):
            stack = [cond]

            while stack:
                node = stack.pop()

                for rule in self.if_cond_rules:
                    if (not allow_non_equivalent) and (
                        not rule.get("equivalent", False)
                    ):
                        continue

                    try:
                        if rule["match"](src, node):
                            candidates.append((rule, node))
                    except Exception:
                        pass

                for child in self._children(node):
                    stack.append(child)

        def apply(cand):
            rule, node = cand

            try:
                new_expr = rule["apply"](src, node)
            except Exception:
                return None

            if not new_expr:
                return None

            return self._replace(src, node, new_expr)

        return self._try_candidates(code, candidates, apply, max_tries)

    def mutate_constant(self, code, max_tries=20):
        # Replace one constant with a donor constant from the same category
        tu = self.parse(code)
        self.parse_cache[code] = tu
        src = code
        candidates = []
        parent_map = self._build_parent_map(tu.cursor)

        for node in self._collect_constant_nodes(tu.cursor):
            old_text = self._extract_literal_text(src, node)
            if old_text is None:
                continue

            cat = self._const_category(src, node, parent_map)
            if cat not in self.allowed_const_categories:
                continue

            pool = list(self.donor_constants_by_cat.get(cat, []))
            pool = [x for x in pool if x != old_text]

            if not pool and cat == "other":
                pool = list(self.donor_constants.get("all", []))
                pool = [x for x in pool if x != old_text]

            if not pool:
                continue

            candidates.append((node, old_text, pool, cat))

        def apply(cand):
            # Replace one literal with a sampled donor literal
            node, old_text, pool, cat = cand
            new_text = random.choice(pool)
            if new_text == old_text:
                return None
            return self._replace(src, node, new_text)

        return self._try_candidates(code, candidates, apply, max_tries)