from clang import cindex


class BranchStructureMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _children(self, node):
        return [c for c in node.get_children() if self.synth.in_main_file(c)]

    def _build_parent_map(self, root):
        # Build child -> parent mapping
        parent = {}

        def visit(node):
            for child in node.get_children():
                parent[child.hash] = node
                visit(child)

        visit(root)
        return parent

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

    def _negate_cond(self, text):
        # Negate a condition string
        return f"!({text.strip()})"

    def apply(self, code, max_tries=20):
        # Unified if-structure mutation:
        # 1) swap existing if/else branches
        # 2) transform:
        #       if (cond) { A; continue; }
        #       B;
        #    into:
        #       if (cond) { A; } else { B; }

        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []
        parent_map = self._build_parent_map(tu.cursor)

        def collect_candidates_in_block(block):
            stmts = self._children(block)
            n = len(stmts)

            for i, stmt in enumerate(stmts):
                if stmt.kind != cindex.CursorKind.IF_STMT or not s.in_main_file(stmt):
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
            if node.kind == cindex.CursorKind.COMPOUND_STMT and s.in_main_file(node):
                collect_candidates_in_block(node)

            for child in node.get_children():
                visit(child)

        visit(tu.cursor)

        def apply_candidate(cand):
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

        return s._try_candidates(code, candidates, apply_candidate, max_tries)