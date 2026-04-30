import random
from collections import defaultdict

from clang import cindex

from pdec.utils import *
from pdec.synth.mutators.shuffle_inblock import ShuffleInBlockMutator
from pdec.synth.mutators.branch_structure_mutation import BranchStructureMutation
from pdec.synth.mutators.branch_condition_mutation import BranchConditionMutation
from pdec.synth.mutators.constant_mutation import ConstantMutation
from pdec.synth.mutators.loop_mutation import LoopMutation
from pdec.synth.mutators.variable_assignment_mutation import VariableAssignmentMutation
from pdec.synth.mutators.peephole_mutation import PeepholeMutation

auto_set_libclang()


class Synthesizer:
    def __init__(self):
        # Common parser state
        self.main_file_name = "tmp.c"
        self.parse_cache = {}

        # Global dedup cache
        self.tried = set()

        # Donor constants
        self.donor_constants = defaultdict(set)
        self.donor_constants_by_cat = defaultdict(set)

        # Public mutation probabilities
        self.mutator_probs = {
            "shuffle_inblock": 0.1,
            "branch_structure_mutation": 0.1,
            "branch_condition_mutation": 0.4,
            "mutate_constant": 0.4,
        }

        # Mutator objects
        self._shuffle_inblock = ShuffleInBlockMutator(self)
        self._branch_structure_mutation = BranchStructureMutation(self)
        self._branch_condition_mutation = BranchConditionMutation(self)
        self._constant_mutation = ConstantMutation(self)
        self._loop_mutation = LoopMutation(self)
        self._variable_assignment_mutation = VariableAssignmentMutation(self)
        self._peephole_mutation = PeepholeMutation(self)

        # Public mutation registry
        self.mutators = {
            "shuffle_inblock": self.shuffle_inblock,
            "branch_structure_mutation": self.branch_structure_mutation,
            "branch_condition_mutation": self.branch_condition_mutation,
            "mutate_constant": self.mutate_constant,
            "loop_mutation": self.loop_mutation,
            "variable_assignment_mutation": self.variable_assignment_mutation,
            "peephole_mutation": self.peephole_mutation,
        }

    def reset_tried(self):
        # Clear global mutation history
        self.tried.clear()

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

    def _try_candidates(self, code, candidates, apply_fn, max_tries):
        # Try random candidates until one compiles
        if not candidates:
            return code

        self.tried.add(code)
        tries = 0

        while tries < max_tries:
            cand = random.choice(candidates)
            tries += 1

            try:
                new_code = apply_fn(cand)
            except Exception:
                continue

            if not new_code or new_code in self.tried:
                continue

            self.tried.add(new_code)

            if self.compile_ok(new_code):
                return new_code

        return code

    def analyze_donors(self, preds):
        return self._constant_mutation.analyze_donors(preds)

    def shuffle_inblock(self, code, max_tries=20):
        return self._shuffle_inblock.apply(code, max_tries=max_tries)

    def branch_structure_mutation(self, code, max_tries=20):
        return self._branch_structure_mutation.apply(code, max_tries=max_tries)

    def branch_condition_mutation(self, code, max_tries=30):
        return self._branch_condition_mutation.apply(
            code,
            max_tries=max_tries,
        )

    def mutate_constant(self, code, max_tries=20):
        return self._constant_mutation.apply(code, max_tries=max_tries)
    

    def loop_mutation(self, code, max_tries=30):
        return self._loop_mutation.apply(code, max_tries=max_tries)
    
    def variable_assignment_mutation(self, code, max_tries=30):
        return self._variable_assignment_mutation.apply(code, max_tries=max_tries)

    def peephole_mutation(self, code, max_tries=30):
        return self._peephole_mutation.apply(code, max_tries=max_tries)