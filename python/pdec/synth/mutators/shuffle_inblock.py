import random

from clang import cindex


class ShuffleInBlockMutator:
    def __init__(self, synthesizer):
        self.synth = synthesizer

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _children(self, node):
        return [c for c in node.get_children() if self.synth.in_main_file(c)]

    def apply(self, code, max_tries=20):
        # Shuffle a contiguous run of simple statements inside compound blocks.
        # Recursively search all compound statements, and only shuffle eligible
        # contiguous direct-child runs.

        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []

        forbidden_kinds = {
            cindex.CursorKind.IF_STMT,
            cindex.CursorKind.FOR_STMT,
            cindex.CursorKind.WHILE_STMT,
            cindex.CursorKind.DO_STMT,
            cindex.CursorKind.SWITCH_STMT,
            cindex.CursorKind.CASE_STMT,
            cindex.CursorKind.DEFAULT_STMT,
            cindex.CursorKind.BREAK_STMT,
            cindex.CursorKind.CONTINUE_STMT,
            cindex.CursorKind.RETURN_STMT,
            cindex.CursorKind.GOTO_STMT,
            cindex.CursorKind.LABEL_STMT,
        }

        def is_shufflable_stmt(stmt):
            # Conservative filter: exclude control-flow/jump/label/decl statements.
            return s.in_main_file(stmt) and stmt.kind not in forbidden_kinds

        def collect_runs(stmts):
            # Return runs as half-open index ranges [l, r)
            runs = []
            start = None

            for i, stmt in enumerate(stmts):
                if is_shufflable_stmt(stmt):
                    if start is None:
                        start = i
                else:
                    if start is not None and i - start >= 2:
                        runs.append((start, i))
                    start = None

            if start is not None and len(stmts) - start >= 2:
                runs.append((start, len(stmts)))

            return runs

        def visit(node):
            # Do not stop recursion at nodes outside the main file, because
            # the root TRANSLATION_UNIT itself is usually not in the main file.
            if node.kind == cindex.CursorKind.COMPOUND_STMT and s.in_main_file(node):
                stmts = self._children(node)
                if len(stmts) >= 2:
                    for l, r in collect_runs(stmts):
                        candidates.append((node, stmts, l, r))

            for child in node.get_children():
                visit(child)

        visit(tu.cursor)

        def apply_candidate(cand):
            # Reorder one contiguous run inside its parent block, preserving
            # original separators by slicing source from each stmt start to the
            # next sibling stmt start, or to the run end for the last one.
            block, stmts, l, r = cand

            run_pieces = []
            for i in range(l, r):
                piece_start = stmts[i].extent.start.offset

                if i + 1 < len(stmts):
                    piece_end = stmts[i + 1].extent.start.offset
                else:
                    # Last direct child in block: keep only up to stmt end,
                    # so we do not eat the closing brace.
                    piece_end = stmts[i].extent.end.offset

                run_pieces.append(src[piece_start:piece_end])

            shuffled = run_pieces[:]
            random.shuffle(shuffled)
            if shuffled == run_pieces:
                return None

            region_start = stmts[l].extent.start.offset
            if r < len(stmts):
                region_end = stmts[r].extent.start.offset
            else:
                region_end = stmts[r - 1].extent.end.offset

            new_region = "".join(shuffled)
            return src[:region_start] + new_region + src[region_end:]

        return s._try_candidates(code, candidates, apply_candidate, max_tries)