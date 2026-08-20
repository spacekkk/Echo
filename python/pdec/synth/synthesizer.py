import random

from clang import cindex

from pdec.utils import *
from pdec.synth.mutators.random_rewrite import RandomRewriteMutator
from pdec.synth.mutators.semantic_rewrite import SemanticRewriteMutator
from pdec.synth.mutators.target_shape_rewrite import TargetShapeRewriteMutator
from pdec.synth.rule_categories import qualify_rule

auto_set_libclang()


class Synthesizer:
    def __init__(self, seed=1234):
        # Common parser state
        self.main_file_name = "tmp.c"
        self.parse_cache = {}
        self.rng = random.Random(seed)

        self._semantic_rewrite = SemanticRewriteMutator(self)
        self._random_rewrite = RandomRewriteMutator(self._semantic_rewrite)
        self._target_shape_rewrite = TargetShapeRewriteMutator()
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

    def rewrite_candidates(
        self,
        code,
        limit=None,
        target_asm=None,
        pred_asm=None,
    ):
        # pred_asm remains accepted for compatibility. Local mutation does not
        # inspect an asm diff; target_asm is used only by exact target-shape
        # fallbacks such as a one-instruction forwarding thunk.
        del pred_asm
        priority = self._target_shape_rewrite.enumerate(code, target_asm)
        candidates = self._semantic_rewrite.enumerate(code)
        tu = self.parse(code)
        candidates.extend(self._random_rewrite.enumerate(code, tu))
        candidates = self._semantic_rewrite._deduplicate(code, candidates)
        self.rng.shuffle(candidates)
        candidates = priority + candidates
        candidates = [
            (qualify_rule(rule), candidate) for rule, candidate in candidates
        ]
        return candidates if limit is None else candidates[:limit]

    def semantic_rewrite(self, code, max_tries=20):
        return self._semantic_rewrite.apply(code, max_tries=max_tries)
