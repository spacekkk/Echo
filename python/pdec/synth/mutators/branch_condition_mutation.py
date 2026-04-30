import random
import re

from clang import cindex


class BranchConditionMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer
        self.if_cond_rules = []
        self._register_if_cond_rules()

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

    def _branch_conditions(self, tu):
        # Collect condition nodes of branch-like syntax:
        #   if (cond) ...
        #   cond ? a : b
        conds = []

        def is_branch(node):
            return (
                node.kind in {
                    cindex.CursorKind.IF_STMT,
                    cindex.CursorKind.CONDITIONAL_OPERATOR,
                }
                and self.synth.in_main_file(node)
            )

        for node in self._collect_nodes(tu.cursor, is_branch):
            children = self._children(node)
            if children:
                conds.append(children[0])

        return conds

    def _register_if_cond_rules(self):
        # Register rewrite rules for branch conditions.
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

    def apply(self, code, max_tries=30, allow_non_equivalent=True):
        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []

        for cond in self._branch_conditions(tu):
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

        def apply_candidate(cand):
            rule, node = cand

            try:
                new_expr = rule["apply"](src, node)
            except Exception:
                return None

            if not new_expr:
                return None

            return self._replace(src, node, new_expr)

        return s._try_candidates(code, candidates, apply_candidate, max_tries)