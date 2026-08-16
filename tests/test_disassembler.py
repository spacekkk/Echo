import unittest

from pdec.disassembler import _DDisasmImage


ASSEMBLY = r"""
.text
.type FUN_401000, @function
FUN_401000:
.cfi_startproc
    nop
    nopl (%rax)
    .byte 0xf
    .byte 0x1f
    .byte 0x40
    .byte 0
    .byte 256
    je .L_401010
    callq FUN_402000
.L_401010:
    movl $.L_500000,%edi
    cmpl %ecx,(.L_600000)(%rip)
    callq puts@PLT
    jmp FUN_401000
    jmp .L_402001
    leaq (.L_700000)(%rip),%rax
.cfi_endproc
.size FUN_401000, . - FUN_401000

.type FUN_402000, @function
FUN_402000:
.L_402001:
    retq
.size FUN_402000, . - FUN_402000

.section .rodata ,"a",@progbits
.L_500000:
    .quad .L_500010
.L_500010:
    .string "hello"
.L_500020:
    .ascii "[m"
    .ascii "a"
    .ascii "i"
    .ascii "n] "
    .string "FUN_402000 failed"
.L_UNUSED:
    .string "unused"

.section .bss ,"aw",@nobits
.L_600000:
    .zero 8
"""


class DDisasmNormalizerTests(unittest.TestCase):
    def test_normalizes_function_and_copies_constant_dependencies(self):
        image = _DDisasmImage(ASSEMBLY)
        function = image.select_function("FUN_401000", 0x401000)
        output, key_map = image.normalize(
            function,
            include_constants=True,
        )

        self.assertEqual(
            output,
            "\n".join(
                [
                    "func0",
                    "\t.byte 256",
                    "\tje BB_1",
                    "\tcallq F_1",
                    "BB_1:",
                    "\tmovl $CONST_1,%edi",
                    "\tcmpl %ecx,(DATA_1)(%rip)",
                    "\tcallq puts",
                    "\tjmp func0",
                    "\tjmp F_2",
                    "\tleaq (ADDR_1)(%rip),%rax",
                    "",
                    "CONSTANTS:",
                    "CONST_1:",
                    "\t.quad CONST_2",
                    "CONST_2:",
                    '\t.string "hello"',
                    "",
                    "DATA:",
                    "DATA_1:",
                    "\t.zero 8",
                ]
            ),
        )
        self.assertEqual(
            key_map,
            {
                "basic_blocks": {".L_401010": "BB_1"},
                "functions": {
                    "FUN_401000": "func0",
                    "FUN_402000": "F_1",
                    ".L_402001": "F_2",
                },
                "constants": {
                    ".L_500000": "CONST_1",
                    ".L_500010": "CONST_2",
                },
                "data": {
                    ".L_600000": "DATA_1",
                },
                "addresses": {
                    ".L_700000": "ADDR_1",
                },
            },
        )
        self.assertNotIn(".cfi_", output)
        self.assertNotRegex(output, r"\bnop")
        self.assertNotIn("@PLT", output)
        self.assertNotIn("unused", output)

    def test_preserves_symbols_inside_string_directives(self):
        assembly = ASSEMBLY.replace(
            '    .quad .L_500010',
            '    .quad .L_500020',
        )
        image = _DDisasmImage(assembly)
        function = image.select_function("FUN_401000", 0x401000)
        output, key_map = image.normalize(function, include_constants=True)

        self.assertIn('\t.string "[main] FUN_402000 failed"', output)
        self.assertNotIn("\t.ascii", output)
        self.assertNotIn("F_2 failed", output)
        self.assertEqual(
            key_map["functions"],
            {"FUN_401000": "func0", "FUN_402000": "F_1", ".L_402001": "F_2"},
        )

    def test_does_not_merge_ascii_without_terminal_string(self):
        assembly = ASSEMBLY.replace(
            '    .quad .L_500010',
            '    .quad .L_500020',
        ).replace(
            '    .string "FUN_402000 failed"',
            '    .ascii "FUN_402000 failed"',
        )
        image = _DDisasmImage(assembly)
        function = image.select_function("FUN_401000", 0x401000)
        output, _ = image.normalize(function, include_constants=True)

        self.assertIn('\t.ascii "[m"', output)
        self.assertIn('\t.ascii "FUN_402000 failed"', output)

    def test_can_omit_constant_payload(self):
        image = _DDisasmImage(ASSEMBLY)
        function = image.select_function("FUN_401000", None)
        output, key_map = image.normalize(
            function,
            include_constants=False,
        )

        self.assertNotIn("CONSTANTS:", output)
        self.assertTrue(key_map["constants"])
        self.assertNotIn("DATA:", output)
        self.assertTrue(key_map["data"])
        self.assertTrue(key_map["addresses"])
        self.assertNotRegex(output, r"\.L_[0-9A-Fa-f]+")


if __name__ == "__main__":
    unittest.main()
