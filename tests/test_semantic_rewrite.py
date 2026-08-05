import re
import unittest
from unittest import mock

from pdec.synth import repair
from pdec.synth.synthesizer import Synthesizer


def compact(text):
    return re.sub(r"\s+", " ", text)


class SemanticRewriteTests(unittest.TestCase):
    def setUp(self):
        self.synth = Synthesizer()

    def candidates(self, body):
        code = f"int func0(int a, int b) {{ {body} }}"
        candidates = self.synth.rewrite_candidates(code)
        for _, candidate in candidates:
            self.assertTrue(self.synth.compile_ok(candidate), candidate)
        return {rule: compact(code) for rule, code in candidates}

    def test_invert_if_else_swaps_arms(self):
        candidates = self.candidates(
            "if (a) { return 1; } else { return 2; }",
        )
        rewritten = candidates["invert_if_else"]
        self.assertIn("if (!(a)) { return 2; } else { return 1; }", rewritten)

    def test_merge_nested_if_preserves_short_circuit(self):
        candidates = self.candidates(
            "if (a) { if (b) { return 1; } } return 0;",
        )
        rewritten = candidates["merge_nested_if"]
        self.assertIn("if ((a) && (b)) { return 1; }", rewritten)

    def test_split_and_if_preserves_short_circuit(self):
        candidates = self.candidates(
            "if (a && b) { return 1; } return 0;",
        )
        rewritten = candidates["split_and_if"]
        self.assertIn("if (a) { if (b) { return 1; } }", rewritten)

    def test_while_to_for(self):
        candidates = self.candidates("while (a) { --a; } return a;")
        rewritten = candidates["while_to_for"]
        self.assertIn("for (; a;) { --a; }", rewritten)

    def test_while_to_guarded_do(self):
        candidates = self.candidates("while (a < b) { ++a; } return a;")
        self.assertIn(
            "if (a < b) do { ++a; } while (a < b);",
            candidates["while_to_guarded_do"],
        )

    def test_general_for_to_while_and_continue_guard(self):
        candidates = self.candidates(
            "for (int i = 0; i < a; ++i) { b += i; } return b;",
        )
        self.assertIn("for_to_while_general", candidates)
        rewritten = candidates["for_to_while_general"]
        self.assertIn(
            "{ int i = 0; while (i < a) { b += i; ++i; } }",
            rewritten,
        )
        unsafe = self.candidates(
            "for (int i = 0; i < a; ++i) { if (i == b) continue; b += i; } "
            "return b;",
        )
        self.assertNotIn("for_to_while_general", unsafe)

    def test_terminal_loop_jump_guards(self):
        continued = self.candidates(
            "while (a--) { if (a == b) continue; b += a; } return b;",
        )
        self.assertIn(
            "if (!(a == b)) { b += a; }",
            continued["invert_terminal_continue_guard"],
        )
        broken = self.candidates(
            "while (a--) { if (a == b) break; b += a; } return b;",
        )
        self.assertIn(
            "if (!(a == b)) { b += a; } else break;",
            broken["invert_terminal_break_guard"],
        )

    def test_hoist_common_branch_suffix(self):
        candidates = self.candidates(
            "int x; if (a) { x = a; x += b; } "
            "else { x = b; x += b; } return x;",
        )
        rewritten = candidates["hoist_common_branch_suffix"]
        self.assertIn(
            "if (a) { x = a; } else { x = b; } x += b;",
            rewritten,
        )

    def test_enumerates_maximal_and_single_common_suffix(self):
        candidates = self.candidates(
            "int x; if (a) { x = a; x += b; x *= 2; } "
            "else { x = b; x += b; x *= 2; } return x;",
        )
        self.assertIn("x += b; x *= 2;", candidates["hoist_common_branch_suffix"])
        self.assertIn(
            "} x *= 2;",
            candidates["hoist_one_common_branch_suffix"],
        )

    def test_merge_sequential_terminators(self):
        candidates = self.candidates(
            "if (a < 0) return -1; if (b < 0) return -1; return a + b;",
        )
        rewritten = candidates["merge_sequential_terminators"]
        self.assertIn(
            "if ((a < 0) || (b < 0)) return -1;",
            rewritten,
        )

    def test_flatten_terminal_else(self):
        candidates = self.candidates(
            "if (a) { b += 1; return b; } else { b -= 1; return b; }",
        )
        rewritten = candidates["flatten_terminal_else"]
        self.assertIn(
            "if (a) { b += 1; return b; } { b -= 1; return b; }",
            rewritten,
        )

    def test_for_to_while_only_accepts_empty_init_and_increment(self):
        candidates = self.candidates("for (; a;) { --a; } return a;")
        self.assertIn(
            "while (a) { --a; }",
            candidates["for_to_while"],
        )
        unsafe = self.candidates(
            "for (int i = 0; i < a; ++i) { b += i; } return b;",
        )
        self.assertNotIn("for_to_while", unsafe)

    def test_split_or_if_preserves_short_circuit(self):
        candidates = self.candidates(
            "if (a || b) { return 1; } return 0;",
        )
        self.assertIn(
            "if (a) { return 1; } else if (b) { return 1; }",
            candidates["split_or_if"],
        )

    def test_merge_or_if_with_identical_arms(self):
        candidates = self.candidates(
            "if (a) { return 1; } else if (b) { return 1; } return 0;",
        )
        self.assertIn(
            "if ((a) || (b)) { return 1; }",
            candidates["merge_or_if"],
        )

    def test_return_ternary_to_if(self):
        candidates = self.candidates("return a ? 17 : 23;")
        self.assertIn(
            "if (a) return 17; else return 23;",
            candidates["return_ternary_to_if"],
        )

    def test_de_morgan_rewrite(self):
        candidates = self.candidates(
            "if (!(a && b)) { return 1; } return 0;",
        )
        rewritten = candidates["de_morgan"]
        self.assertIn("if ((!(a)) || (!(b)))", rewritten)

    def test_one_node_enumerates_all_applicable_rewrites(self):
        candidates = self.candidates(
            "if (a && b) { return 1; } else { return 2; }",
        )
        self.assertIn("invert_if_else", candidates)
        self.assertIn("if_returns_to_ternary", candidates)

    def test_if_returns_and_assignments_to_ternary(self):
        returns = self.candidates(
            "if (a) return b + 1; else return b - 1;",
        )
        self.assertIn(
            "return (a) ? (b + 1) : (b - 1);",
            returns["if_returns_to_ternary"],
        )
        assignments = self.candidates(
            "int x; if (a) { x = b; } else { x = a + b; } return x;",
        )
        self.assertIn(
            "x = (a) ? (b) : (a + b);",
            assignments["if_assignments_to_ternary"],
        )

    def test_comparison_swap_rejects_changed_evaluation_order(self):
        safe = self.candidates("if (a < b) return 1; return 0;")
        self.assertIn("(b) > (a)", safe["swap_comparison"])
        call = self.candidates("if (func0(a, b) < b) return 1; return 0;")
        self.assertNotIn("swap_comparison", call)
        increment = self.candidates("if (a++ < b) return 1; return 0;")
        self.assertNotIn("swap_comparison", increment)

    def test_terminal_guard_inversion(self):
        candidates = self.candidates(
            "if (a) { b += 3; return b; } b -= 2; return b;",
        )
        rewritten = candidates["invert_terminal_guard"]
        self.assertIn(
            "if (!(a)) { b -= 2; return b; } b += 3; return b;",
            rewritten,
        )

    def test_nested_terminal_guard_inversion(self):
        candidates = self.candidates(
            "if (a) { if (b) return 1; b += 2; return b; } return 0;",
        )
        rewritten = candidates["invert_terminal_guard"]
        self.assertIn(
            "if (a) { if (!(b)) { b += 2; return b; } return 1; }",
            rewritten,
        )

    def test_adjacent_guard_returns_to_ternary(self):
        candidates = self.candidates(
            "if (a < b) return a + 1; return b - 1;",
        )
        self.assertIn(
            "return (a < b) ? (a + 1) : (b - 1);",
            candidates["guard_returns_to_ternary"],
        )

    def test_void_function_implicit_terminal_return(self):
        code = (
            "void func0(int a, int *b) { "
            "if (a) { *b += 1; return; } *b -= 2; }"
        )
        candidates = self.synth.rewrite_candidates(code)
        compiled = {
            rule: candidate
            for rule, candidate in candidates
            if self.synth.compile_ok(candidate)
        }
        self.assertIn("invert_void_terminal_guard", compiled)
        self.assertIn(
            "if (!(a)) { *b -= 2; } *b += 1;",
            compact(compiled["invert_void_terminal_guard"]),
        )

    def test_no_value_synthesis_api_or_candidates(self):
        self.assertNotIn("mutate_constant", self.synth.mutators)
        candidates = self.candidates(
            "if (a) { return 17; } else { return 23; }",
        )
        self.assertTrue(all("17" in code and "23" in code for code in candidates.values()))

    @mock.patch.object(repair, "Compiler")
    @mock.patch.object(repair, "edit_dist")
    def test_search_accepts_any_strict_rewrite_improvement(
        self,
        edit_dist,
        compiler_class,
    ):
        seed = "int func0(int a) { if (a) return 1; else return 2; }"
        compiler_class.return_value.apply.side_effect = ["seed asm", "better asm"]
        edit_dist.side_effect = [0.4, 0.3]
        result = repair._search_one_seed(
            {
                "name": "f",
                "target_asm": "target",
                "seed_code": seed,
                "config": "// Config: gcc-12 || -O2",
                "max_steps": 1,
                "timeout_s": 10,
                "candidates_per_round": 1,
            },
        )
        self.assertEqual(result["best_dist"], 0.3)
        self.assertEqual(result["rules_applied"], ["flatten_terminal_else"])

    @mock.patch.object(repair, "Synthesizer")
    @mock.patch.object(repair, "Compiler")
    @mock.patch.object(repair, "edit_dist")
    def test_search_uses_equal_distance_rewrite_as_stepping_stone(
        self,
        edit_dist,
        compiler_class,
        synthesizer_class,
    ):
        seed = "int func0(int a) { return a; }"
        neutral = "int func0(int a) { return (a); }"
        better = "int func0(int a) { if (a) return 1; return 0; }"
        synthesizer_class.return_value.rewrite_candidates.side_effect = [
            [("neutral", neutral)],
            [("improve", better)],
            [],
        ]
        compiler_class.return_value.apply.side_effect = [
            "seed asm",
            "neutral asm",
            "better asm",
        ]
        edit_dist.side_effect = [0.4, 0.4, 0.2]
        result = repair._search_one_seed(
            {
                "name": "f",
                "target_asm": "target",
                "seed_code": seed,
                "config": "// Config: gcc-12 || -O2",
                "max_steps": 3,
                "timeout_s": 10,
                "candidates_per_round": 1,
            },
        )
        self.assertEqual(result["best_dist"], 0.2)
        self.assertEqual(result["rules_applied"], ["neutral", "improve"])


if __name__ == "__main__":
    unittest.main()
