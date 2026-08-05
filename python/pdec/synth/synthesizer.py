from clang import cindex

from pdec.utils import *
from pdec.synth.mutators.semantic_rewrite import SemanticRewriteMutator

auto_set_libclang()


class Synthesizer:
    def __init__(self):
        # Common parser state
        self.main_file_name = "tmp.c"
        self.parse_cache = {}

        self._semantic_rewrite = SemanticRewriteMutator(self)
        self.mutators = {"semantic_rewrite": self.semantic_rewrite}

    def reset_tried(self):
        pass

    def parse(self, code):
        tu = self.parse_cache.get(code)
        if tu is not None:
            return tu

        # Parse C code into a translation unit.
        # Do not automatically cache here. Individual mutators may cache the
        # current input code explicitly, matching the original behavior.
        index = cindex.Index.create()
        tu = index.parse(
            self.main_file_name,
            args=["-std=c11"],
            unsaved_files=[(self.main_file_name, code)],
        )
        return tu

    def in_main_file(self, node):
        # Check whether a node belongs to the main file
        try:
            return (
                node.location.file is not None
                and node.location.file.name == self.main_file_name
            )
        except Exception:
            return False

    def compile_ok(self, code):
        # Check whether the code parses without errors
        tu = self.parse(code)
        for d in tu.diagnostics:
            if d.severity >= d.Error:
                return False
        return True

    def analyze_donors(self, preds):
        # Kept so older callers do not fail; semantic rewrites need no donors.
        return None

    def rewrite_candidates(self, code, limit=None):
        return self._semantic_rewrite.enumerate(code, limit=limit)

    def semantic_rewrite(self, code, max_tries=20):
        return self._semantic_rewrite.apply(code, max_tries=max_tries)
