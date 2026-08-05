"""Semantics-preserving rewrites for guard returns."""

from clang import cindex


class GuardRewrite:
    """Generate range replacements for terminating guard patterns."""

    def __init__(self, host):
        self.host = host

    def _direct_return_expr(self, source, statement):
        if statement.kind == cindex.CursorKind.COMPOUND_STMT:
            children = self.host._children(statement)
            if len(children) != 1:
                return None
            statement = children[0]
        if statement.kind != cindex.CursorKind.RETURN_STMT:
            return None
        children = self.host._children(statement)
        if len(children) != 1:
            return None
        return self.host._text(source, children[0]).strip()

    def _adjacent_returns(self, source, block):
        statements = self.host._children(block)
        for index, statement in enumerate(statements[:-1]):
            if statement.kind != cindex.CursorKind.IF_STMT:
                continue
            parts = self.host._children(statement)
            if len(parts) != 2:
                continue
            condition, then_statement = parts
            yes = self._direct_return_expr(source, then_statement)
            no = self._direct_return_expr(source, statements[index + 1])
            if yes is None or no is None:
                continue
            cond = self.host._text(source, condition).strip()
            yield (
                "guard_returns_to_ternary",
                statement.extent.start.offset,
                self.host._statement_end(source, statements[index + 1]),
                f"return ({cond}) ? ({yes}) : ({no});",
            )

    def _void_terminal_guard(self, source, function, body):
        try:
            is_void = function.result_type.kind == cindex.TypeKind.VOID
        except Exception:
            return
        if not is_void:
            return

        statements = self.host._children(body)
        forbidden = {
            cindex.CursorKind.GOTO_STMT,
            cindex.CursorKind.LABEL_STMT,
            cindex.CursorKind.CASE_STMT,
            cindex.CursorKind.DEFAULT_STMT,
        }
        for index, statement in enumerate(statements[:-1]):
            if statement.kind != cindex.CursorKind.IF_STMT:
                continue
            parts = self.host._children(statement)
            if len(parts) != 2:
                continue
            condition, then_statement = parts
            terminal = self.host._terminal_return(source, then_statement)
            if terminal is None:
                continue
            then_prefix, returned = terminal
            # This rule is specifically for a bare ``return;``.  A valued
            # return in a malformed void function is not a safe match.
            return_node = self.host._children(then_statement)
            if then_statement.kind == cindex.CursorKind.RETURN_STMT:
                return_node = then_statement
            elif return_node:
                return_node = return_node[-1]
            else:
                continue
            if (
                return_node.kind != cindex.CursorKind.RETURN_STMT
                or self.host._children(return_node)
            ):
                continue

            tail = statements[index + 1:]
            if any(
                node.kind in forbidden
                for item in tail
                for node in self.host._walk_including(item)
            ):
                continue
            tail_text = source[
                tail[0].extent.start.offset:
                self.host._statement_end(source, tail[-1])
            ]
            cond = self.host._text(source, condition).strip()
            # The removed bare return is replaced by the implicit return at
            # the end of the void function.
            del returned
            yield (
                "invert_void_terminal_guard",
                statement.extent.start.offset,
                self.host._statement_end(source, tail[-1]),
                f"if (!({cond})) {{ {tail_text} }} {then_prefix}",
            )

    def enumerate(self, source, translation_unit):
        for node in self.host._walk(translation_unit.cursor):
            if node.kind == cindex.CursorKind.COMPOUND_STMT:
                yield from self._adjacent_returns(source, node)
                # Both sides of this rewrite explicitly return, so it is safe
                # in nested compounds too; no enclosing fallthrough survives.
                yield from self.host._invert_terminal_guard(source, node)

        for function in self.host._children(translation_unit.cursor):
            if function.kind != cindex.CursorKind.FUNCTION_DECL:
                continue
            bodies = [
                child
                for child in self.host._children(function)
                if child.kind == cindex.CursorKind.COMPOUND_STMT
            ]
            if bodies:
                yield from self._void_terminal_guard(
                    source,
                    function,
                    bodies[-1],
                )
