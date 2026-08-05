"""Robust loop-shape rewrites."""

from clang import cindex


class LoopRewrite:
    def __init__(self, host):
        self.host = host

    def _contains(self, node, kinds):
        return any(
            child.kind in kinds
            for child in self.host._walk_including(node)
        )

    def _single_jump(self, statement):
        if statement.kind == cindex.CursorKind.COMPOUND_STMT:
            children = self.host._children(statement)
            if len(children) != 1:
                return None
            statement = children[0]
        if statement.kind in {
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
        }:
            return statement.kind
        return None

    def _terminal_guard_ranges(self, source, loop):
        children = self.host._children(loop)
        if not children:
            return
        body = children[-1]
        if body.kind != cindex.CursorKind.COMPOUND_STMT:
            return
        statements = self.host._children(body)
        for index, statement in enumerate(statements[:-1]):
            if statement.kind != cindex.CursorKind.IF_STMT:
                continue
            parts = self.host._children(statement)
            if len(parts) != 2:
                continue
            condition, then_statement = parts
            jump = self._single_jump(then_statement)
            if jump is None:
                continue
            tail = statements[index + 1:]
            if self._contains(
                body,
                {
                    cindex.CursorKind.GOTO_STMT,
                    cindex.CursorKind.LABEL_STMT,
                    cindex.CursorKind.CASE_STMT,
                    cindex.CursorKind.DEFAULT_STMT,
                },
            ):
                continue
            cond = self.host._text(source, condition).strip()
            tail_text = source[
                tail[0].extent.start.offset:
                self.host._statement_end(source, tail[-1])
            ]
            replacement = f"if (!({cond})) {{ {tail_text} }}"
            if jump == cindex.CursorKind.BREAK_STMT:
                replacement += " else break;"
                rule = "invert_terminal_break_guard"
            else:
                rule = "invert_terminal_continue_guard"
            yield (
                rule,
                statement.extent.start.offset,
                self.host._statement_end(source, tail[-1]),
                replacement,
            )

    def _while_to_guarded_do(self, source, node):
        children = self.host._children(node)
        if len(children) != 2:
            return None
        condition, body = children
        # Labels or gotos crossing the newly introduced if scope are fragile.
        if self._contains(
            body,
            {
                cindex.CursorKind.GOTO_STMT,
                cindex.CursorKind.LABEL_STMT,
                cindex.CursorKind.CASE_STMT,
                cindex.CursorKind.DEFAULT_STMT,
            },
        ):
            return None
        cond = self.host._text(source, condition).strip()
        body_text = self.host._statement_text(source, body)
        return f"if ({cond}) do {body_text} while ({cond});"

    def _for_to_while(self, source, node):
        children = self.host._children(node)
        if not children:
            return None
        body = children[-1]
        header = source[node.extent.start.offset:body.extent.start.offset]
        parts = self.host._split_for_header(header)
        if parts is None:
            return None
        initializer, condition, increment = (part.strip() for part in parts)
        if not initializer and not increment:
            return None  # Covered by the smaller legacy rewrite.
        if self._contains(
            body,
            {
                cindex.CursorKind.CONTINUE_STMT,
                cindex.CursorKind.GOTO_STMT,
                cindex.CursorKind.LABEL_STMT,
                cindex.CursorKind.CASE_STMT,
                cindex.CursorKind.DEFAULT_STMT,
            },
        ):
            return None

        body_text = self.host._statement_text(source, body).strip()
        if (
            body.kind == cindex.CursorKind.COMPOUND_STMT
            and body_text.startswith("{")
            and body_text.endswith("}")
        ):
            body_text = body_text[1:-1]
        condition = condition or "1"
        init_statement = f"{initializer};" if initializer else ""
        increment_statement = f"{increment};" if increment else ""
        return (
            f"{{ {init_statement} while ({condition}) "
            f"{{ {body_text} {increment_statement} }} }}"
        )

    def enumerate_node(self, source, node):
        if node.kind == cindex.CursorKind.WHILE_STMT:
            replacement = self._while_to_guarded_do(source, node)
            if replacement is not None:
                yield "while_to_guarded_do", replacement
        elif node.kind == cindex.CursorKind.FOR_STMT:
            replacement = self._for_to_while(source, node)
            if replacement is not None:
                yield "for_to_while_general", replacement

    def enumerate_ranges(self, source, translation_unit):
        loop_kinds = {
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.FOR_STMT,
            cindex.CursorKind.DO_STMT,
        }
        for node in self.host._walk(translation_unit.cursor):
            if node.kind in loop_kinds:
                yield from self._terminal_guard_ranges(source, node)
