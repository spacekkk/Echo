import unittest

from pdec.compiler import collect_defined_func_names, infer_entry_func_name


class CompilerFunctionDetectionTests(unittest.TestCase):
    def test_ignores_leading_used_attribute(self):
        code = "__attribute__((used)) int func0(int value) { return value; }"

        self.assertEqual(collect_defined_func_names(code), ["func0"])
        self.assertEqual(infer_entry_func_name(code), "func0")

    def test_ignores_nested_multi_argument_attribute(self):
        code = """
            int __attribute__((noinline, visibility("hidden")))
            target(void) { return 1; }
        """

        self.assertEqual(collect_defined_func_names(code), ["target"])
        self.assertEqual(infer_entry_func_name(code), "target")


if __name__ == "__main__":
    unittest.main()
