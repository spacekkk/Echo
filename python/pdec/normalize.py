from clang.cindex import Index, CursorKind, Config
from dataclasses import dataclass
from typing import Dict, List
import os
import tempfile

Config.set_library_file("../../scripts/cc/clang/14/lib/libclang.so")


@dataclass
class Replacement:
    start: int
    end: int
    text: str


class Normalizer:
    def __init__(self, source: str, filename: str):
        self.source = source
        self.filename = os.path.abspath(filename)

        self.func_map: Dict[str, str] = {}
        self.var_map: Dict[str, str] = {}
        self.func_cnt = 0
        self.var_cnt = 0

        self.replacements: List[Replacement] = []

    def normalize(self, clang_args=None) -> str:
        if clang_args is None:
            clang_args = ["-xc", "-std=c11"]

        if "-w" not in clang_args:
            clang_args = list(clang_args) + ["-w"]

        index = Index.create()
        tu = index.parse(self.filename, args=clang_args)

        root = tu.cursor
        self._visit(root)

        return self._apply_replacements(self.source, self.replacements)

    def _visit(self, cursor):
        kind = cursor.kind

        if self._is_from_main_file(cursor):
            if kind == CursorKind.FUNCTION_DECL:
                self._handle_decl(cursor, is_func=True)
            elif kind in (CursorKind.PARM_DECL, CursorKind.VAR_DECL):
                self._handle_decl(cursor, is_func=False)
            elif kind == CursorKind.DECL_REF_EXPR:
                self._handle_decl_ref(cursor)

        for child in cursor.get_children():
            self._visit(child)

    def _handle_decl(self, cursor, is_func: bool):
        name = cursor.spelling
        if not name:
            return

        usr = cursor.get_usr()
        if not usr:
            return

        start = cursor.location.offset
        end = start + len(name)

        repl = self._assign_func_name(usr) if is_func else self._assign_var_name(usr)
        self.replacements.append(Replacement(start, end, repl))

    def _handle_decl_ref(self, cursor):
        ref = cursor.referenced
        if ref is None:
            return

        usr = ref.get_usr()
        if not usr:
            return

        if ref.kind == CursorKind.FUNCTION_DECL:
            repl = self._assign_func_name(usr)
        elif ref.kind in (CursorKind.PARM_DECL, CursorKind.VAR_DECL):
            repl = self._assign_var_name(usr)
        else:
            return

        name = cursor.spelling
        if not name:
            return

        start = cursor.location.offset
        end = start + len(name)
        self.replacements.append(Replacement(start, end, repl))

    def _assign_func_name(self, usr: str) -> str:
        if usr not in self.func_map:
            self.func_cnt += 1
            self.func_map[usr] = f"f_{self.func_cnt}"
        return self.func_map[usr]

    def _assign_var_name(self, usr: str) -> str:
        if usr not in self.var_map:
            self.var_cnt += 1
            self.var_map[usr] = f"v_{self.var_cnt}"
        return self.var_map[usr]

    def _is_from_main_file(self, cursor) -> bool:
        loc = cursor.location
        if loc.file is None:
            return False
        try:
            return os.path.abspath(loc.file.name) == self.filename
        except Exception:
            return False

    @staticmethod
    def _apply_replacements(source: str, reps: List[Replacement]) -> str:
        uniq = {}
        for r in reps:
            uniq[(r.start, r.end)] = r.text
        reps2 = [Replacement(s, e, t) for (s, e), t in uniq.items()]
        reps2.sort(key=lambda r: (r.start, r.end), reverse=True)

        out = source
        for r in reps2:
            out = out[:r.start] + r.text + out[r.end:]
        return out


def normalize_c_code(code: str, clang_args=None) -> str:
    lines = code.splitlines()

    removed = 0
    new_lines = []
    for line in lines:
        if removed < 2 and line.lstrip().startswith("//"):
            removed += 1
            continue
        new_lines.append(line)

    code = "\n".join(new_lines)

    if clang_args is None:
        clang_args = ["-xc", "-std=c11"]
    if "-w" not in clang_args:
        clang_args = list(clang_args) + ["-w"]

    tmp_path = None
    try:
        with tempfile.NamedTemporaryFile(
            mode="w",
            suffix=".c",
            encoding="utf-8",
            delete=False,
        ) as f:
            f.write(code)
            tmp_path = f.name

        normalizer = Normalizer(code, tmp_path)
        return normalizer.normalize(clang_args=clang_args)
    finally:
        if tmp_path and os.path.exists(tmp_path):
            os.remove(tmp_path)