"""Small, semantics-preserving rewrites that expose alternative C control flow."""

import re

from clang import cindex

from pdec.synth.mutators.branch_rewrite import BranchRewrite
from pdec.synth.mutators.guard_rewrite import GuardRewrite
from pdec.synth.mutators.loop_rewrite import LoopRewrite


class SemanticRewriteMutator:
    """Enumerate deterministic control-flow rewrites in priority order."""

    def __init__(self, synthesizer):
        self.synth = synthesizer
        self._branch_rewrite = BranchRewrite(self)
        self._guard_rewrite = GuardRewrite(self)
        self._loop_rewrite = LoopRewrite(self)

    def _children(self, node):
        return [
            child
            for child in node.get_children()
            if self.synth.in_main_file(child)
        ]

    @staticmethod
    def _text(source, node):
        return source[node.extent.start.offset:node.extent.end.offset]

    @staticmethod
    def _statement_end(source, node):
        """Include clang's occasionally excluded trailing semicolon."""
        end = node.extent.end.offset
        cursor = end
        while cursor < len(source) and source[cursor].isspace():
            cursor += 1
        if cursor < len(source) and source[cursor] == ";":
            return cursor + 1
        return end

    def _statement_text(self, source, node):
        return source[node.extent.start.offset:self._statement_end(source, node)]

    @staticmethod
    def _replace(source, node, replacement):
        start = node.extent.start.offset
        end = node.extent.end.offset
        return source[:start] + replacement + source[end:]

    def _walk(self, root):
        for node in root.get_children():
            if self.synth.in_main_file(node):
                yield node
            yield from self._walk(node)

    def _swap_if_else(self, source, node):
        children = self._children(node)
        if len(children) != 3:
            return None
        condition, then_stmt, else_stmt = children

        # An ``else if`` is one AST node. Rewriting it as an ordinary else
        # still preserves meaning, but produces awkward and unstable text.
        if else_stmt.kind == cindex.CursorKind.IF_STMT:
            return None

        cond = self._text(source, condition).strip()
        then_text = self._statement_text(source, then_stmt)
        else_text = self._statement_text(source, else_stmt)
        return f"if (!({cond})) {else_text} else {then_text}"

    def _merge_nested_if(self, source, node):
        outer = self._children(node)
        if len(outer) != 2:
            return None
        outer_cond, outer_body = outer
        if outer_body.kind != cindex.CursorKind.COMPOUND_STMT:
            return None

        body_children = self._children(outer_body)
        if len(body_children) != 1:
            return None
        inner_node = body_children[0]
        if inner_node.kind != cindex.CursorKind.IF_STMT:
            return None

        inner = self._children(inner_node)
        if len(inner) != 2:
            return None
        inner_cond, inner_body = inner
        lhs = self._text(source, outer_cond).strip()
        rhs = self._text(source, inner_cond).strip()
        body = self._text(source, inner_body)
        return f"if (({lhs}) && ({rhs})) {body}"

    def _split_and_if(self, source, node):
        children = self._children(node)
        if len(children) != 2:
            return None
        condition, body = children
        if condition.kind != cindex.CursorKind.BINARY_OPERATOR:
            return None

        operands = self._children(condition)
        if len(operands) != 2:
            return None
        lhs, rhs = operands
        between = source[lhs.extent.end.offset:rhs.extent.start.offset]
        if "&&" not in between:
            return None

        lhs_text = self._text(source, lhs).strip()
        rhs_text = self._text(source, rhs).strip()
        body_text = self._text(source, body)
        return f"if ({lhs_text}) {{ if ({rhs_text}) {body_text} }}"

    def _split_or_if(self, source, node):
        children = self._children(node)
        if len(children) != 2:
            return None
        condition, body = children
        operands = self._binary_operands(source, condition, "||")
        if operands is None:
            return None
        lhs, rhs = operands
        body_text = self._text(source, body)
        return (
            f"if ({self._text(source, lhs).strip()}) {body_text} "
            f"else if ({self._text(source, rhs).strip()}) {body_text}"
        )

    def _merge_or_if(self, source, node):
        children = self._children(node)
        if len(children) != 3:
            return None
        lhs_cond, lhs_body, else_node = children
        if else_node.kind != cindex.CursorKind.IF_STMT:
            return None
        inner = self._children(else_node)
        if len(inner) != 2:
            return None
        rhs_cond, rhs_body = inner
        if self._text(source, lhs_body).strip() != self._text(
            source,
            rhs_body,
        ).strip():
            return None
        lhs = self._text(source, lhs_cond).strip()
        rhs = self._text(source, rhs_cond).strip()
        body = self._text(source, lhs_body)
        return f"if (({lhs}) || ({rhs})) {body}"

    def _unwrap_expr(self, node):
        while node.kind in {
            cindex.CursorKind.PAREN_EXPR,
            cindex.CursorKind.UNEXPOSED_EXPR,
        }:
            children = self._children(node)
            if len(children) != 1:
                break
            node = children[0]
        return node

    def _binary_operands(self, source, node, operator):
        node = self._unwrap_expr(node)
        if node.kind != cindex.CursorKind.BINARY_OPERATOR:
            return None
        operands = self._children(node)
        if len(operands) != 2:
            return None
        lhs, rhs = operands
        between = source[lhs.extent.end.offset:rhs.extent.start.offset]
        tokens = [token.spelling for token in node.get_tokens()]
        if operator not in tokens and operator not in between:
            return None
        return lhs, rhs

    def _binary_info(self, source, node):
        """Return operands and the top-level operator, using clang tokens.

        Looking only at the source between child extents is tempting, but that
        text may contain comments or nested operators.  Requiring a single
        operator token in the gap makes malformed/ambiguous ASTs a no-match.
        """
        node = self._unwrap_expr(node)
        if node.kind not in {
            cindex.CursorKind.BINARY_OPERATOR,
            cindex.CursorKind.COMPOUND_ASSIGNMENT_OPERATOR,
        }:
            return None
        children = self._children(node)
        if len(children) != 2:
            return None
        lhs, rhs = children
        gap_start = lhs.extent.end.offset
        gap_end = rhs.extent.start.offset
        operators = {
            token.spelling
            for token in node.get_tokens()
            if gap_start <= token.extent.start.offset
            and token.extent.end.offset <= gap_end
        }
        known = operators & {
            "=", "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=",
            "<<=", ">>=", "==", "!=", "<", ">", "<=", ">=", "+", "-",
            "*", "/", "%", "&", "|", "^", "<<", ">>", "&&", "||",
        }
        if len(known) != 1:
            return None
        return lhs, rhs, known.pop()

    def _side_effect_free(self, node):
        """Conservative check used before changing operand evaluation order."""
        unsafe = {
            cindex.CursorKind.CALL_EXPR,
            cindex.CursorKind.COMPOUND_ASSIGNMENT_OPERATOR,
        }
        if node.kind in unsafe:
            return False
        if node.kind == cindex.CursorKind.UNARY_OPERATOR:
            tokens = {token.spelling for token in node.get_tokens()}
            if "++" in tokens or "--" in tokens:
                return False
        info = self._binary_info("", node)
        if info is not None and info[2] == "=":
            return False
        return all(self._side_effect_free(child) for child in self._children(node))

    def _swap_comparison(self, source, node):
        info = self._binary_info(source, node)
        if info is None:
            return None
        lhs, rhs, operator = info
        swapped = {
            "==": "==", "!=": "!=", "<": ">", ">": "<",
            "<=": ">=", ">=": "<=",
        }.get(operator)
        if swapped is None:
            return None
        if not self._side_effect_free(lhs) or not self._side_effect_free(rhs):
            return None
        return (
            f"({self._text(source, rhs).strip()}) {swapped} "
            f"({self._text(source, lhs).strip()})"
        )

    def _swap_commutative(self, source, node):
        """Swap safe operands to expose another instruction schedule."""
        info = self._binary_info(source, node)
        if info is None:
            return None
        lhs, rhs, operator = info
        if operator not in {"+", "*", "&", "|", "^"}:
            return None
        if not self._side_effect_free(lhs) or not self._side_effect_free(rhs):
            return None
        return (
            f"({self._text(source, rhs).strip()}) {operator} "
            f"({self._text(source, lhs).strip()})"
        )

    def _return_text(self, source, node):
        if node.kind == cindex.CursorKind.COMPOUND_STMT:
            node = self._single_statement(self._children(node))
            if node is None:
                return None
        if node.kind != cindex.CursorKind.RETURN_STMT:
            return None
        children = self._children(node)
        if len(children) != 1:
            return None
        return self._text(source, children[0]).strip()

    def _if_returns_to_ternary(self, source, node):
        children = self._children(node)
        if len(children) != 3:
            return None
        condition, then_stmt, else_stmt = children
        yes = self._return_text(source, then_stmt)
        no = self._return_text(source, else_stmt)
        if yes is None or no is None:
            return None
        cond = self._text(source, condition).strip()
        return f"return ({cond}) ? ({yes}) : ({no});"

    @staticmethod
    def _single_statement(children):
        if len(children) != 1:
            return None
        return children[0]

    def _assignment_text(self, source, node):
        if node.kind == cindex.CursorKind.COMPOUND_STMT:
            node = self._single_statement(self._children(node))
            if node is None:
                return None
        info = self._binary_info(source, node)
        if info is None or info[2] != "=":
            return None
        lhs, rhs, _ = info
        lhs_text = re.sub(r"\s+", "", self._text(source, lhs))
        return lhs_text, self._text(source, lhs).strip(), self._text(source, rhs).strip()

    def _if_assignments_to_ternary(self, source, node):
        children = self._children(node)
        if len(children) != 3:
            return None
        condition, then_stmt, else_stmt = children
        yes = self._assignment_text(source, then_stmt)
        no = self._assignment_text(source, else_stmt)
        if yes is None or no is None or yes[0] != no[0]:
            return None
        cond = self._text(source, condition).strip()
        return f"{yes[1]} = ({cond}) ? ({yes[2]}) : ({no[2]});"

    def _terminal_return(self, source, statement):
        """Split a statement that unconditionally ends in a direct return."""
        if statement.kind == cindex.CursorKind.RETURN_STMT:
            return "", self._statement_text(source, statement)
        if statement.kind != cindex.CursorKind.COMPOUND_STMT:
            return None
        statements = self._children(statement)
        if not statements or statements[-1].kind != cindex.CursorKind.RETURN_STMT:
            return None
        returned = statements[-1]
        # Preserve everything inside the braces except the final return.  This
        # avoids rebuilding declarations, comments, or macro-originated text.
        prefix = source[
            statement.extent.start.offset + 1:returned.extent.start.offset
        ]
        return prefix, self._statement_text(source, returned)

    def _invert_terminal_guard(self, source, block):
        """Invert a final guard-return and move its fallthrough into the guard.

        At function end,
          if (c) { A; return x; } B; return y;
        is equivalent to
          if (!c) { B; return y; } A; return x;
        This is a common decompiler CFG discrepancy and, unlike a general
        statement shuffle, is justified by both paths terminating.
        """
        if block.kind != cindex.CursorKind.COMPOUND_STMT:
            return []
        statements = self._children(block)
        results = []
        forbidden = {
            cindex.CursorKind.GOTO_STMT,
            cindex.CursorKind.LABEL_STMT,
            cindex.CursorKind.CASE_STMT,
            cindex.CursorKind.DEFAULT_STMT,
        }
        for index, statement in enumerate(statements[:-1]):
            if statement.kind != cindex.CursorKind.IF_STMT:
                continue
            parts = self._children(statement)
            if len(parts) != 2:
                continue
            condition, then_stmt = parts
            terminal = self._terminal_return(source, then_stmt)
            if terminal is None:
                continue
            then_prefix, then_return = terminal
            tail = statements[index + 1:]
            if not tail or tail[-1].kind != cindex.CursorKind.RETURN_STMT:
                continue
            if any(
                node.kind in forbidden
                for item in tail
                for node in self._walk_including(item)
            ):
                continue
            tail_text = source[
                tail[0].extent.start.offset:self._statement_end(source, tail[-1])
            ]
            cond = self._text(source, condition).strip()
            replacement = (
                f"if (!({cond})) {{ {tail_text} }} "
                f"{then_prefix}{then_return}"
            )
            results.append((
                "invert_terminal_guard",
                statement.extent.start.offset,
                self._statement_end(source, tail[-1]),
                replacement,
            ))
        return results

    def _walk_including(self, root):
        yield root
        for child in self._children(root):
            yield from self._walk_including(child)

    def _de_morgan(self, source, node):
        children = self._children(node)
        if len(children) != 2:
            return None
        condition = self._unwrap_expr(children[0])
        if condition.kind != cindex.CursorKind.UNARY_OPERATOR:
            return None
        unary_children = self._children(condition)
        if len(unary_children) != 1:
            return None
        operand = self._unwrap_expr(unary_children[0])
        prefix = source[
            condition.extent.start.offset:operand.extent.start.offset
        ]
        if "!" not in prefix:
            return None

        for old_op, new_op in (("&&", "||"), ("||", "&&")):
            operands = self._binary_operands(source, operand, old_op)
            if operands is None:
                continue
            lhs, rhs = operands
            lhs_text = self._text(source, lhs).strip()
            rhs_text = self._text(source, rhs).strip()
            replacement = f"(!({lhs_text})) {new_op} (!({rhs_text}))"
            start = children[0].extent.start.offset
            end = children[0].extent.end.offset
            return (
                source[node.extent.start.offset:start]
                + replacement
                + source[end:node.extent.end.offset]
            )
        return None

    def _while_to_for(self, source, node):
        children = self._children(node)
        if len(children) != 2:
            return None
        condition, body = children
        cond = self._text(source, condition).strip()
        body_text = self._text(source, body)
        return f"for (; {cond};) {body_text}"

    @staticmethod
    def _split_for_header(header):
        left = header.find("(")
        right = header.rfind(")")
        if left < 0 or right <= left:
            return None
        content = header[left + 1:right]
        parts = []
        start = 0
        depth = 0
        quote = None
        escaped = False
        for index, char in enumerate(content):
            if quote is not None:
                if escaped:
                    escaped = False
                elif char == "\\":
                    escaped = True
                elif char == quote:
                    quote = None
                continue
            if char in {"'", '"'}:
                quote = char
            elif char in "([{":
                depth += 1
            elif char in ")]}":
                depth -= 1
            elif char == ";" and depth == 0:
                parts.append(content[start:index])
                start = index + 1
        parts.append(content[start:])
        return parts if len(parts) == 3 else None

    def _for_to_while(self, source, node):
        children = self._children(node)
        if not children:
            return None
        body = children[-1]
        header = source[node.extent.start.offset:body.extent.start.offset]
        parts = self._split_for_header(header)
        if parts is None:
            return None
        initializer, condition, increment = (part.strip() for part in parts)
        if initializer or not condition or increment:
            return None
        return f"while ({condition}) {self._text(source, body)}"

    def _return_ternary_to_if(self, source, node):
        children = self._children(node)
        if len(children) != 1:
            return None
        ternary = self._unwrap_expr(children[0])
        if ternary.kind != cindex.CursorKind.CONDITIONAL_OPERATOR:
            return None
        parts = self._children(ternary)
        if len(parts) != 3:
            return None
        condition, true_expr, false_expr = parts
        cond = self._text(source, condition).strip()
        yes = self._text(source, true_expr).strip()
        no = self._text(source, false_expr).strip()
        return f"if ({cond}) return {yes}; else return {no};"

    def enumerate(self, code, limit=None):
        """Return ``[(rule_name, rewritten_code), ...]`` without compiling."""
        tu = self.synth.parse(code)
        candidates = []

        for rule, start, end, replacement in self._guard_rewrite.enumerate(
            code,
            tu,
        ):
            candidates.append((
                rule,
                code[:start] + replacement + code[end:],
            ))
        for rule, start, end, replacement in self._loop_rewrite.enumerate_ranges(
            code,
            tu,
        ):
            candidates.append((
                rule,
                code[:start] + replacement + code[end:],
            ))
        for rule, start, end, replacement in self._branch_rewrite.enumerate_ranges(
            code,
            tu,
        ):
            candidates.append((
                rule,
                code[:start] + replacement + code[end:],
            ))

        for node in self._walk(tu.cursor):
            rewrites = []
            rewrites.extend(self._loop_rewrite.enumerate_node(code, node))
            rewrites.extend(self._branch_rewrite.enumerate_node(code, node))
            if node.kind == cindex.CursorKind.IF_STMT:
                rewrites.extend([
                    ("invert_if_else", self._swap_if_else(code, node)),
                    ("if_returns_to_ternary", self._if_returns_to_ternary(code, node)),
                    ("if_assignments_to_ternary", self._if_assignments_to_ternary(code, node)),
                    ("merge_or_if", self._merge_or_if(code, node)),
                    ("merge_nested_if", self._merge_nested_if(code, node)),
                    ("split_and_if", self._split_and_if(code, node)),
                    ("split_or_if", self._split_or_if(code, node)),
                    ("de_morgan", self._de_morgan(code, node)),
                ])
            elif node.kind == cindex.CursorKind.WHILE_STMT:
                rewrites.append(("while_to_for", self._while_to_for(code, node)))
            elif node.kind == cindex.CursorKind.FOR_STMT:
                rewrites.append(("for_to_while", self._for_to_while(code, node)))
            elif node.kind == cindex.CursorKind.RETURN_STMT:
                rewrites.append(
                    ("return_ternary_to_if", self._return_ternary_to_if(code, node))
                )
            elif node.kind == cindex.CursorKind.BINARY_OPERATOR:
                rewrites.append(("swap_comparison", self._swap_comparison(code, node)))
                rewrites.append(("swap_commutative", self._swap_commutative(code, node)))

            for rule, replacement in rewrites:
                if replacement is None:
                    continue
                candidates.append((rule, self._replace(code, node, replacement)))
                if limit is not None and len(candidates) >= limit:
                    return self._deduplicate(code, candidates)[:limit]

        result = self._deduplicate(code, candidates)
        return result if limit is None else result[:limit]

    @staticmethod
    def _deduplicate(code, candidates):
        seen = {code}
        result = []
        for rule, candidate in candidates:
            if candidate in seen:
                continue
            seen.add(candidate)
            result.append((rule, candidate))
        return result

    def apply(self, code, max_tries=20):
        """Compatibility API: return the first valid deterministic rewrite."""
        for _, candidate in self.enumerate(code, limit=max_tries):
            if self.synth.compile_ok(candidate):
                return candidate
        return code
