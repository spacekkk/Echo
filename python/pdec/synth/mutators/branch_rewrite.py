"""Larger semantics-preserving branch-shape rewrites."""

import re

from clang import cindex


class BranchRewrite:
    def __init__(self, host):
        self.host = host

    @staticmethod
    def _normalized(text):
        return re.sub(r"\s+", "", text)

    def _common_suffix(self, source, node, requested_count=None):
        children = self.host._children(node)
        if len(children) != 3:
            return None
        condition, then_body, else_body = children
        if (
            then_body.kind != cindex.CursorKind.COMPOUND_STMT
            or else_body.kind != cindex.CursorKind.COMPOUND_STMT
        ):
            return None
        then_statements = self.host._children(then_body)
        else_statements = self.host._children(else_body)
        if not then_statements or not else_statements:
            return None
        forbidden = {
            cindex.CursorKind.DECL_STMT,
            cindex.CursorKind.LABEL_STMT,
            cindex.CursorKind.CASE_STMT,
            cindex.CursorKind.DEFAULT_STMT,
        }
        common_count = 0
        for then_item, else_item in zip(
            reversed(then_statements),
            reversed(else_statements),
        ):
            if then_item.kind in forbidden or else_item.kind in forbidden:
                break
            then_text = self.host._statement_text(source, then_item)
            else_text = self.host._statement_text(source, else_item)
            if self._normalized(then_text) != self._normalized(else_text):
                break
            common_count += 1
        if not common_count:
            return None
        if requested_count is not None:
            common_count = min(common_count, requested_count)

        then_first = then_statements[-common_count]
        else_first = else_statements[-common_count]
        then_last = then_statements[-1]
        then_prefix = source[
            then_body.extent.start.offset + 1:then_first.extent.start.offset
        ]
        else_prefix = source[
            else_body.extent.start.offset + 1:else_first.extent.start.offset
        ]
        common_text = source[
            then_first.extent.start.offset:
            self.host._statement_end(source, then_last)
        ]
        condition_text = self.host._text(source, condition).strip()
        return (
            f"if ({condition_text}) {{ {then_prefix} }} "
            f"else {{ {else_prefix} }} {common_text}"
        )

    def _single_terminator(self, source, statement):
        if statement.kind == cindex.CursorKind.COMPOUND_STMT:
            statements = self.host._children(statement)
            if len(statements) != 1:
                return None
            statement = statements[0]
        if statement.kind not in {
            cindex.CursorKind.RETURN_STMT,
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
        }:
            return None
        return self.host._statement_text(source, statement)

    def _ends_in_terminator(self, statement):
        if statement.kind in {
            cindex.CursorKind.RETURN_STMT,
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
        }:
            return True
        if statement.kind != cindex.CursorKind.COMPOUND_STMT:
            return False
        statements = self.host._children(statement)
        return bool(statements) and statements[-1].kind in {
            cindex.CursorKind.RETURN_STMT,
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
        }

    def _flatten_terminal_else(self, source, node):
        children = self.host._children(node)
        if len(children) != 3:
            return None
        condition, then_body, else_body = children
        if not self._ends_in_terminator(then_body):
            return None
        cond = self.host._text(source, condition).strip()
        then_text = self.host._statement_text(source, then_body)
        else_text = self.host._statement_text(source, else_body)
        return f"if ({cond}) {then_text} {else_text}"

    def _merge_sequential_terminators(self, source, block):
        statements = self.host._children(block)
        for index, first in enumerate(statements[:-1]):
            if first.kind != cindex.CursorKind.IF_STMT:
                continue
            first_parts = self.host._children(first)
            if len(first_parts) != 2:
                continue
            first_cond, first_body = first_parts
            first_terminal = self._single_terminator(source, first_body)
            if first_terminal is None:
                continue
            conditions = [self.host._text(source, first_cond).strip()]
            last = first
            for following in statements[index + 1:]:
                if following.kind != cindex.CursorKind.IF_STMT:
                    break
                parts = self.host._children(following)
                if len(parts) != 2:
                    break
                condition, body = parts
                terminal = self._single_terminator(source, body)
                if (
                    terminal is None
                    or self._normalized(terminal)
                    != self._normalized(first_terminal)
                ):
                    break
                conditions.append(self.host._text(source, condition).strip())
                last = following
            if len(conditions) < 2:
                continue
            merged_condition = " || ".join(
                f"({condition})" for condition in conditions
            )
            yield (
                "merge_sequential_terminators",
                first.extent.start.offset,
                self.host._statement_end(source, last),
                f"if ({merged_condition}) {first_terminal}",
            )

    def enumerate_ranges(self, source, translation_unit):
        for node in self.host._walk(translation_unit.cursor):
            if node.kind == cindex.CursorKind.COMPOUND_STMT:
                yield from self._merge_sequential_terminators(source, node)

    def enumerate_node(self, source, node):
        if node.kind != cindex.CursorKind.IF_STMT:
            return
        replacement = self._common_suffix(source, node)
        if replacement is not None:
            yield "hoist_common_branch_suffix", replacement
            single = self._common_suffix(source, node, requested_count=1)
            if single is not None and single != replacement:
                yield "hoist_one_common_branch_suffix", single
        replacement = self._flatten_terminal_else(source, node)
        if replacement is not None:
            yield "flatten_terminal_else", replacement
