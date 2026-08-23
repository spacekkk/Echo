import os
import tempfile
import unittest
from pathlib import Path

from echo.configs import Config, config_from_environment, prediction_configs
from echo.disassembler import is_binary_file, load_function_manifest
from echo.utils import reset_directory, sanitize_filename_component


class CommonHelperTests(unittest.TestCase):
    def test_config_from_injected_environment(self):
        config, compiler, text, flags = config_from_environment(
            {"CC": "gcc-13", "FLAGS": '-O2 -DNAME="a b"'},
            compiler_key="CC",
            flags_key="FLAGS",
        )
        self.assertEqual(compiler, "gcc-13")
        self.assertEqual(text, '-O2 -DNAME="a b"')
        self.assertEqual(flags, ["-O2", "-DNAME=a b"])
        self.assertEqual(config.flags, flags)

    def test_prediction_config_precedes_default_fallback(self):
        default = Config(compiler="gcc-13", flags=["-O3"])
        configs = prediction_configs(
            "// Config: clang-14 || -O1\nint func0(void) { return 0; }",
            default,
        )
        self.assertEqual(
            [(item.compiler, item.flags) for item in configs],
            [("clang-14", ["-O1"]), ("gcc-13", ["-O3"])],
        )

        self.assertEqual(prediction_configs("int func0(void) { return 0; }", default), [default])

    def test_filesystem_helpers(self):
        with tempfile.TemporaryDirectory() as root:
            directory = Path(root, "output")
            directory.mkdir()
            Path(directory, "stale").write_text("old")
            reset_directory(directory)
            self.assertEqual(list(directory.iterdir()), [])

            elf = Path(root, "program")
            elf.write_bytes(b"\x7fELFpayload")
            self.assertTrue(is_binary_file(elf))
            self.assertFalse(is_binary_file(Path(root, "missing")))

        self.assertEqual(
            sanitize_filename_component("-O3 -march=x86/64"),
            "O3_march-x86_64",
        )
        self.assertEqual(sanitize_filename_component(""), "default")

    def test_load_function_manifest(self):
        with tempfile.TemporaryDirectory() as root:
            binary = Path(root, "image.bin")
            binary.write_bytes(b"\x7fELF")
            Path(root, "functions.tsv").write_text(
                "task_1\timage.bin\tmain\t0x1000\t0x1000-0x1010,0x1020-0x1030\n",
                encoding="utf-8",
            )
            tasks = load_function_manifest(root)

        self.assertEqual(len(tasks), 1)
        self.assertEqual(tasks[0]["task_name"], "task_1")
        self.assertEqual(tasks[0]["entry"], 0x1000)
        self.assertEqual(tasks[0]["ranges"], [(0x1000, 0x1010), (0x1020, 0x1030)])
        self.assertTrue(os.path.isabs(tasks[0]["binary_path"]))


if __name__ == "__main__":
    unittest.main()
