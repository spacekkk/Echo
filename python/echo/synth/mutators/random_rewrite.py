"""General exploratory C mutations, independent of assembly-diff guesses."""

import re

from clang import cindex


class RandomRewriteMutator:
    """Enumerate non-equivalent local alternatives for randomized sampling.

    This class only proposes source candidates. The repair loop recompiles each
    candidate and remains solely responsible for accepting an improvement.
    """

    def __init__(self, host):
        self.host = host

    def _replace(self, source, node, replacement):
        return self.host._replace(source, node, replacement)

    def _operator_variants(self, source, node):
        info = self.host._binary_info(source, node)
        if info is None:
            return
        lhs, rhs, operator = info
        alternatives = {
            "<": ("<=", ">", ">="),
            "<=": ("<", ">", ">="),
            ">": (">=", "<", "<="),
            ">=": (">", "<", "<="),
            "==": ("!=",),
            "!=": ("==",),
            "&&": ("||",),
            "||": ("&&",),
            "+": ("-",),
            "-": ("+",),
            "&": ("|", "^"),
            "|": ("&", "^"),
            "^": ("&", "|"),
        }.get(operator, ())
        if not alternatives:
            return
        lhs_text = self.host._text(source, lhs).strip()
        rhs_text = self.host._text(source, rhs).strip()
        for replacement_op in alternatives:
            yield (
                f"random_operator_{operator}_to_{replacement_op}",
                self._replace(
                    source,
                    node,
                    f"({lhs_text}) {replacement_op} ({rhs_text})",
                ),
            )

        if operator in {"<", "<=", ">", ">=", "==", "!="}:
            # Unlike swap_comparison, retain the operator. This deliberately
            # changes ordered comparisons and explores a common decompiler
            # ambiguity; recompilation still decides whether it is useful.
            yield (
                "random_swap_comparison_operands",
                self._replace(
                    source,
                    node,
                    f"({rhs_text}) {operator} ({lhs_text})",
                ),
            )

    def _integer_variants(self, source, node):
        tokens = list(node.get_tokens())
        if len(tokens) != 1:
            return
        spelling = tokens[0].spelling
        # Keep this deliberately conservative: character constants, suffixes,
        # floating literals, macro expansions and embedded text are untouched.
        try:
            value = int(spelling, 0)
        except ValueError:
            return
        if value < 0:
            return
        replacements = {value + 1}
        if value > 0:
            replacements.add(value - 1)
        for replacement in sorted(replacements):
            yield (
                f"random_integer_{value}_to_{replacement}",
                self._replace(source, node, str(replacement)),
            )

    def _negate_condition(self, source, node):
        children = self.host._children(node)
        if not children:
            return
        condition = children[0]
        condition_text = self.host._text(source, condition).strip()
        yield (
            "random_negate_condition",
            self._replace(source, condition, f"!({condition_text})"),
        )

    def _signedness_variants(self, source, node):
        if node.kind not in {
            cindex.CursorKind.PARM_DECL,
            cindex.CursorKind.VAR_DECL,
            cindex.CursorKind.FIELD_DECL,
        }:
            return
        text = self.host._text(source, node)
        type_prefix = text[:max(0, text.find(node.spelling))]
        match = re.search(
            r"\b(unsigned\s+)?(char|short|int|long)\b",
            type_prefix,
        )
        if match is None:
            return
        replacement = (
            match.group(2) if match.group(1)
            else f"unsigned {match.group(2)}"
        )
        start = node.extent.start.offset + match.start()
        end = node.extent.start.offset + match.end()
        yield (
            "random_type_toggle_signedness",
            source[:start] + replacement + source[end:],
        )

    def _pointer_restore_variants(self, source, translation_unit):
        """Snapshot pointer parameters and restore them before later loops."""
        loop_kinds = {
            cindex.CursorKind.FOR_STMT,
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.DO_STMT,
        }
        for function in self.host._children(translation_unit.cursor):
            if function.kind != cindex.CursorKind.FUNCTION_DECL:
                continue
            children = self.host._children(function)
            bodies = [n for n in children if n.kind == cindex.CursorKind.COMPOUND_STMT]
            if not bodies:
                continue
            body = bodies[-1]
            loops = [n for n in self.host._walk_including(body) if n.kind in loop_kinds]
            params = [
                n for n in children
                if n.kind == cindex.CursorKind.PARM_DECL
                and n.spelling
                and n.type.kind == cindex.TypeKind.POINTER
            ]
            for loop in loops:
                earlier = source[body.extent.start.offset + 1:loop.extent.start.offset]
                loop_text = self.host._text(source, loop)
                affected = []
                for param in params:
                    name = param.spelling
                    if not re.search(rf"\b{re.escape(name)}\b", loop_text):
                        continue
                    if re.search(
                        rf"(?:\b{re.escape(name)}\s*(?:\+\+|--)|"
                        rf"(?:\+\+|--)\s*{re.escape(name)}\b|"
                        rf"\b{re.escape(name)}\s*[+-]=)",
                        earlier,
                    ):
                        affected.append(name)
                if not affected:
                    continue
                declarations = " ".join(
                    f"__typeof__({name}) __echo_saved_{name} = {name};"
                    for name in affected
                )
                restores = " ".join(
                    f"{name} = __echo_saved_{name};" for name in affected
                )
                with_declarations = (
                    source[:body.extent.start.offset + 1]
                    + declarations
                    + source[body.extent.start.offset + 1:]
                )
                insertion = loop.extent.start.offset + len(declarations)
                yield (
                    "random_restore_mutated_pointer_parameters",
                    with_declarations[:insertion] + restores + with_declarations[insertion:],
                )

    def enumerate(self, source, translation_unit):
        candidates = []
        candidates.extend(self._pointer_restore_variants(source, translation_unit))
        condition_kinds = {
            cindex.CursorKind.IF_STMT,
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.DO_STMT,
        }
        for node in self.host._walk(translation_unit.cursor):
            if node.kind == cindex.CursorKind.BINARY_OPERATOR:
                candidates.extend(self._operator_variants(source, node) or ())
            elif node.kind == cindex.CursorKind.INTEGER_LITERAL:
                candidates.extend(self._integer_variants(source, node) or ())
            elif node.kind in condition_kinds:
                candidates.extend(self._negate_condition(source, node) or ())
            candidates.extend(self._signedness_variants(source, node) or ())
        return candidates
