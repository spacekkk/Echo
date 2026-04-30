import random
import re

from clang import cindex


class LoopMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer
        self.loop_rules = []
        self._register_loop_rules()

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _children(self, node):
        return [c for c in node.get_children() if self.synth.in_main_file(c)]

    def _collect_nodes(self, root, pred):
        out = []

        def visit(node):
            if pred(node):
                out.append(node)
            for child in node.get_children():
                visit(child)

        visit(root)
        return out

    def _line_bounds(self, src, pos):
        l = src.rfind("\n", 0, pos) + 1
        r = src.find("\n", pos)
        if r == -1:
            r = len(src)
        else:
            r += 1
        return l, r

    def _indent_at(self, src, pos):
        l, _ = self._line_bounds(src, pos)
        line = src[l:pos]
        m = re.match(r"[ \t]*", line)
        return m.group(0) if m else ""

    def _is_loop_stmt(self, node):
        return node.kind in {
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.FOR_STMT,
        }

    def _loop_condition_and_body(self, node):
        children = self._children(node)

        if node.kind == cindex.CursorKind.WHILE_STMT:
            if len(children) < 2:
                return None, None
            return children[0], children[1]

        if node.kind == cindex.CursorKind.FOR_STMT:
            if len(children) < 2:
                return None, None

            body = children[-1]
            cond = None

            for child in children[:-1]:
                if child.kind not in {
                    cindex.CursorKind.DECL_STMT,
                    cindex.CursorKind.UNEXPOSED_EXPR,
                }:
                    cond = child
                    break

            return cond, body

        return None, None

    def _body_statements(self, body):
        if body.kind != cindex.CursorKind.COMPOUND_STMT:
            return []
        return self._children(body)

    def _insert_positions_in_body(self, body):
        stmts = self._body_statements(body)
        out = []

        for stmt in stmts:
            if stmt.kind in {
                cindex.CursorKind.CASE_STMT,
                cindex.CursorKind.DEFAULT_STMT,
                cindex.CursorKind.LABEL_STMT,
            }:
                continue
            out.append(stmt.extent.start.offset)

        return out

    def _collect_branch_conditions_inside(self, root):
        conds = []

        for node in self._collect_nodes(root, lambda n: self.synth.in_main_file(n)):
            if node.kind == cindex.CursorKind.IF_STMT:
                children = self._children(node)
                if children:
                    conds.append(children[0])

            elif node.kind == cindex.CursorKind.CONDITIONAL_OPERATOR:
                children = self._children(node)
                if children:
                    conds.append(children[0])

        return conds

    def _binary_info(self, src, node):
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
        info = self._binary_info(src, node)
        if info is None or info["op"] != op:
            return [node]

        return (
            self._flatten_logical(src, info["lhs"], op)
            + self._flatten_logical(src, info["rhs"], op)
        )

    def _dedup_keep_order(self, items):
        seen = set()
        out = []

        for item in items:
            key = item.strip()
            if not key or key in seen:
                continue
            seen.add(key)
            out.append(key)

        return out

    def _guard_expr_candidates(self, src, loop_cond, loop_body):
        exprs = []

        if loop_cond is not None:
            cond_text = self._text(src, loop_cond).strip()
            if cond_text:
                exprs.append(cond_text)

            info = self._binary_info(src, loop_cond)
            if info is not None and info["op"] in {"&&", "||"}:
                for part in self._flatten_logical(src, loop_cond, info["op"]):
                    text = self._text(src, part).strip()
                    if text:
                        exprs.append(text)

        for cond in self._collect_branch_conditions_inside(loop_body):
            text = self._text(src, cond).strip()
            if text:
                exprs.append(text)

            info = self._binary_info(src, cond)
            if info is not None and info["op"] in {"&&", "||"}:
                for part in self._flatten_logical(src, cond, info["op"]):
                    part_text = self._text(src, part).strip()
                    if part_text:
                        exprs.append(part_text)

        return self._dedup_keep_order(exprs)

    def _negate(self, expr):
        expr = expr.strip()

        m = re.match(r"^\(?\s*\*\s*([A-Za-z_]\w*)\s*\)?$", expr)
        if m:
            return f"!*{m.group(1)}"

        if expr.startswith("!"):
            rest = expr[1:].strip()
            if rest:
                return rest

        return f"!({expr})"

    def _already_has_break_guard_near(self, src, pos, break_expr):
        lookahead = src[pos:pos + 180]
        escaped = re.escape(break_expr)
        return re.search(
            rf"if\s*\(\s*{escaped}\s*\)\s*\{{?\s*break\s*;",
            lookahead,
        ) is not None

    def _make_break_guard(self, indent, break_expr):
        return (
            f"{indent}if ({break_expr}) {{\n"
            f"{indent}  break;\n"
            f"{indent}}}\n"
        )

    def _register_loop_rules(self):
        self.loop_rules.append({
            "name": "insert_break_guard",
            "collect": self._collect_insert_break_guard_candidates,
            "apply": self._apply_insert_break_guard,
        })

    def _collect_insert_break_guard_candidates(self, src, tu):
        candidates = []

        loops = self._collect_nodes(
            tu.cursor,
            lambda node: self._is_loop_stmt(node) and self.synth.in_main_file(node),
        )

        for loop in loops:
            loop_cond, loop_body = self._loop_condition_and_body(loop)
            if loop_body is None:
                continue

            if loop_body.kind != cindex.CursorKind.COMPOUND_STMT:
                continue

            insert_positions = self._insert_positions_in_body(loop_body)
            if not insert_positions:
                continue

            guard_exprs = self._guard_expr_candidates(src, loop_cond, loop_body)
            if not guard_exprs:
                continue

            for insert_pos in insert_positions:
                indent = self._indent_at(src, insert_pos)

                for expr in guard_exprs:
                    break_expr = self._negate(expr)

                    if self._already_has_break_guard_near(src, insert_pos, break_expr):
                        continue

                    candidates.append({
                        "kind": "insert_break_guard",
                        "insert_pos": insert_pos,
                        "guard": self._make_break_guard(indent, break_expr),
                    })

        return candidates

    def _apply_insert_break_guard(self, src, cand):
        insert_pos = cand["insert_pos"]
        guard = cand["guard"]
        return src[:insert_pos] + guard + src[insert_pos:]

    def apply(self, code, max_tries=30):
        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []

        for rule in self.loop_rules:
            try:
                for cand in rule["collect"](src, tu):
                    candidates.append((rule, cand))
            except Exception:
                pass

        def apply_candidate(item):
            rule, cand = item
            try:
                return rule["apply"](src, cand)
            except Exception:
                return None

        return s._try_candidates(code, candidates, apply_candidate, max_tries)