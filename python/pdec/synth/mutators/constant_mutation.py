import random
import re

from clang import cindex


class ConstantMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer
        self.allowed_const_categories = {
            "size",
            "assign_rhs",
            "condition",
            "other",
        }

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _replace(self, src, node, new_text):
        s = node.extent.start.offset
        e = node.extent.end.offset
        return src[:s] + new_text + src[e:]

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
            lambda node: self.synth.in_main_file(node) and node.kind in const_kinds,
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

    def analyze_donors(self, preds):
        # Extract constants from donor programs
        s = self.synth
        s.donor_constants.clear()
        s.donor_constants_by_cat.clear()

        if not preds:
            return

        for pred in preds:
            if not pred or not isinstance(pred, str):
                continue

            try:
                tu = s.parse(pred)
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

                s.donor_constants[key].add(text)
                s.donor_constants["all"].add(text)

                cat = self._const_category(pred, node, parent_map)
                s.donor_constants_by_cat[cat].add(text)

    def apply(self, code, max_tries=20):
        # Replace one constant with a donor constant from the same category
        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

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

            pool = list(s.donor_constants_by_cat.get(cat, []))
            pool = [x for x in pool if x != old_text]

            if not pool and cat == "other":
                pool = list(s.donor_constants.get("all", []))
                pool = [x for x in pool if x != old_text]

            if not pool:
                continue

            candidates.append((node, old_text, pool, cat))

        def apply_candidate(cand):
            # Replace one literal with a sampled donor literal
            node, old_text, pool, cat = cand
            new_text = random.choice(pool)
            if new_text == old_text:
                return None
            return self._replace(src, node, new_text)

        return s._try_candidates(code, candidates, apply_candidate, max_tries)