import random
import re

from clang import cindex


class VariableAssignmentMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer
        self.assignment_rules = []
        self._register_assignment_rules()

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _replace_range(self, src, start, end, new_text):
        return src[:start] + new_text + src[end:]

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
        if node.kind != cindex.CursorKind.BINARY_OPERATOR:
            return None

        children = self._children(node)
        if len(children) != 2:
            return None

        lhs, rhs = children
        mid = src[lhs.extent.end.offset:rhs.extent.start.offset]

        m = re.search(
            r"<<=|>>=|\+=|-=|\*=|/=|%=|&=|\|=|\^=|=|<<|>>|\|\||&&|==|!=|<=|>=|<|>|\+|-|\*|/|%|&|\||\^",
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
            "lhs_start": lhs.extent.start.offset,
            "lhs_end": lhs.extent.end.offset,
            "rhs_start": rhs.extent.start.offset,
            "rhs_end": rhs.extent.end.offset,
        }

    def _is_assignment_op(self, op):
        return op in {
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
        }

    def _is_literal_node(self, node):
        return node.kind in {
            cindex.CursorKind.INTEGER_LITERAL,
            cindex.CursorKind.FLOATING_LITERAL,
            cindex.CursorKind.CHARACTER_LITERAL,
            cindex.CursorKind.STRING_LITERAL,
        }

    def _is_simple_rhs_text(self, text):
        text = text.strip()

        if not text:
            return False

        # Identifiers / globals / locals
        if re.match(r"^[A-Za-z_]\w*$", text):
            return True

        # Integer constants, including simple suffixes.
        if re.match(r"^[+-]?(0[xX][0-9A-Fa-f]+|\d+)([uUlL]*)$", text):
            return True

        # Character literals
        if re.match(r"^'.*'$", text):
            return True

        # String literals
        if re.match(r'^".*"$', text):
            return True

        return False

    def _rhs_kind(self, text):
        text = text.strip()

        if re.match(r"^[A-Za-z_]\w*$", text):
            return "ident"

        if re.match(r"^[+-]?(0[xX][0-9A-Fa-f]+|\d+)([uUlL]*)$", text):
            return "int"

        if re.match(r"^'.*'$", text):
            return "char"

        if re.match(r'^".*"$', text):
            return "string"

        return "expr"

    def _collect_assignments(self, src, tu):
        assignments = []

        nodes = self._collect_nodes(
            tu.cursor,
            lambda node: (
                self.synth.in_main_file(node)
                and node.kind == cindex.CursorKind.BINARY_OPERATOR
            ),
        )

        for node in nodes:
            info = self._binary_info(src, node)
            if info is None:
                continue

            if not self._is_assignment_op(info["op"]):
                continue

            rhs_text = info["rhs_text"]
            lhs_text = info["lhs_text"]

            if not rhs_text or not lhs_text:
                continue

            assignments.append({
                "node": node,
                "op": info["op"],
                "lhs_text": lhs_text,
                "rhs_text": rhs_text,
                "lhs_start": info["lhs_start"],
                "lhs_end": info["lhs_end"],
                "rhs_start": info["rhs_start"],
                "rhs_end": info["rhs_end"],
                "rhs_kind": self._rhs_kind(rhs_text),
                "simple_rhs": self._is_simple_rhs_text(rhs_text),
            })

        return assignments

    def _same_assignment_family(self, a, b):
        # Conservative grouping:
        # - same assignment operator
        # - RHS are both simple identifiers or both integers
        #
        # This covers:
        #   v3->f14 = G25;  <-> v3->f13 = G22;
        #   G5[0] = G1;     <-> G5[1] = G3;
        #   G1 += 4;        <-> G1 += 7;
        if a["op"] != b["op"]:
            return False

        if a["rhs_kind"] != b["rhs_kind"]:
            return False

        if a["rhs_kind"] in {"ident", "int", "char", "string"}:
            return True

        return False

    def _dedup_keep_order(self, items):
        seen = set()
        out = []

        for item in items:
            if item in seen:
                continue
            seen.add(item)
            out.append(item)

        return out

    def _parse_int_literal(self, text):
        text = text.strip()
        m = re.match(r"^([+-]?)(0[xX][0-9A-Fa-f]+|\d+)([uUlL]*)$", text)
        if not m:
            return None

        sign, body, suffix = m.groups()

        try:
            base = 16 if body.lower().startswith("0x") else 10
            value = int(body, base)
            if sign == "-":
                value = -value
        except Exception:
            return None

        return value, suffix, base

    def _format_int_literal(self, value, suffix, base):
        if base == 16:
            if value < 0:
                return "-0x%x%s" % (-value, suffix)
            return "0x%x%s" % (value, suffix)

        return f"{value}{suffix}"

    def _nearby_int_candidates(self, text):
        parsed = self._parse_int_literal(text)
        if parsed is None:
            return []

        value, suffix, base = parsed

        deltas = [-4, -3, -2, -1, 1, 2, 3, 4]
        vals = []

        for d in deltas:
            new_value = value + d
            if new_value < 0 and value >= 0:
                continue
            vals.append(self._format_int_literal(new_value, suffix, base))

        # Also useful for switch/table-style constants.
        for v in range(max(0, value - 8), value + 9):
            if v == value:
                continue
            vals.append(self._format_int_literal(v, suffix, base))

        return self._dedup_keep_order(vals)

    def _register_assignment_rules(self):
        self.assignment_rules.append({
            "name": "replace_rhs_with_peer_rhs",
            "collect": self._collect_replace_rhs_with_peer_rhs,
            "apply": self._apply_replace_rhs,
        })

        self.assignment_rules.append({
            "name": "swap_assignment_rhs",
            "collect": self._collect_swap_assignment_rhs,
            "apply": self._apply_swap_rhs,
        })

        self.assignment_rules.append({
            "name": "mutate_integer_rhs_local",
            "collect": self._collect_mutate_integer_rhs_local,
            "apply": self._apply_replace_rhs,
        })

    def _collect_replace_rhs_with_peer_rhs(self, src, tu):
        candidates = []
        assignments = self._collect_assignments(src, tu)

        for a in assignments:
            pool = []

            for b in assignments:
                if a is b:
                    continue

                if not self._same_assignment_family(a, b):
                    continue

                if b["rhs_text"] == a["rhs_text"]:
                    continue

                pool.append(b["rhs_text"])

            pool = self._dedup_keep_order(pool)

            for new_rhs in pool:
                candidates.append({
                    "kind": "replace_rhs_with_peer_rhs",
                    "target": a,
                    "new_rhs": new_rhs,
                })

        return candidates

    def _collect_swap_assignment_rhs(self, src, tu):
        candidates = []
        assignments = self._collect_assignments(src, tu)

        n = len(assignments)

        for i in range(n):
            for j in range(i + 1, n):
                a = assignments[i]
                b = assignments[j]

                if not self._same_assignment_family(a, b):
                    continue

                if a["rhs_text"] == b["rhs_text"]:
                    continue

                # Avoid overlapping ranges.
                if not (
                    a["rhs_end"] <= b["rhs_start"]
                    or b["rhs_end"] <= a["rhs_start"]
                ):
                    continue

                candidates.append({
                    "kind": "swap_assignment_rhs",
                    "a": a,
                    "b": b,
                })

        return candidates

    def _collect_mutate_integer_rhs_local(self, src, tu):
        candidates = []
        assignments = self._collect_assignments(src, tu)

        for a in assignments:
            if a["rhs_kind"] != "int":
                continue

            for new_rhs in self._nearby_int_candidates(a["rhs_text"]):
                if new_rhs == a["rhs_text"]:
                    continue

                candidates.append({
                    "kind": "mutate_integer_rhs_local",
                    "target": a,
                    "new_rhs": new_rhs,
                })

        return candidates

    def _apply_replace_rhs(self, src, cand):
        target = cand["target"]
        new_rhs = cand["new_rhs"]

        return self._replace_range(
            src,
            target["rhs_start"],
            target["rhs_end"],
            new_rhs,
        )

    def _apply_swap_rhs(self, src, cand):
        a = cand["a"]
        b = cand["b"]

        # Replace from right to left to preserve offsets.
        if a["rhs_start"] < b["rhs_start"]:
            first = b
            second = a
        else:
            first = a
            second = b

        out = self._replace_range(
            src,
            first["rhs_start"],
            first["rhs_end"],
            second["rhs_text"],
        )

        out = self._replace_range(
            out,
            second["rhs_start"],
            second["rhs_end"],
            first["rhs_text"],
        )

        return out

    def apply(self, code, max_tries=30):
        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []

        for rule in self.assignment_rules:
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