"""Whole-function fallbacks for unmistakably small target shapes."""

import re


class TargetShapeRewriteMutator:
    _TAIL_JUMP_RE = re.compile(
        r"^func0\s*\n\s*jmpq?\s+F_(\d+)\s*$",
        re.IGNORECASE,
    )

    def enumerate(self, source, target_asm):
        """Generate a minimal wrapper for a one-instruction direct tail jump.

        This intentionally replaces an unreliable decompilation wholesale, but
        only when the target contains exactly one direct symbolic jump. It is
        keyed by assembly shape, never by benchmark, function name or address.
        """
        del source
        match = self._TAIL_JUMP_RE.fullmatch((target_asm or "").strip())
        if match is None:
            return []
        callee = int(match.group(1))
        return [(
            "target_single_tail_jump",
            f"extern void func{callee}(void);\n"
            f"void func0(void) {{ func{callee}(); }}\n",
        )]
