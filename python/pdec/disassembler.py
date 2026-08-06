"""Function-oriented normalization of DDisasm assembly output.

DDisasm recovers the functions and data objects for the complete binary in
one pass.  This module splits that output into functions and presents the
selected function using stable, address-independent names:

* the selected function is ``func0``;
* its basic blocks are ``BB_1``, ``BB_2``, ...;
* referenced anonymous functions are ``F_1``, ``F_2``, ...; and
* referenced read-only data objects are ``CONST_1``, ``CONST_2``, ....

The data objects are copied from DDisasm's assembly.  No attempt is made to
guess whether their bytes represent strings, integers, floats, or pointers.
"""

from __future__ import annotations

import argparse
import fcntl
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path

from tqdm import tqdm


_TYPE_FUNCTION_RE = re.compile(
    r"^\s*\.type\s+([^,\s]+)\s*,\s*@function\s*$",
    re.IGNORECASE,
)
_SIZE_RE = re.compile(r"^\s*\.size\s+([^,\s]+)\s*,")
_LABEL_RE = re.compile(r"^\s*([A-Za-z_.$][\w.$@-]*):\s*(?:#.*)?$")
_SECTION_RE = re.compile(r"^\s*\.section\s+([^,\s]+)")
_SYMBOL_RE = re.compile(
    r"(?<![\w.@])\$?([A-Za-z_.][\w.$@-]*)(?![\w.$@])"
)
_ANONYMOUS_FUNCTION_RE = re.compile(
    r"^(?:FUN_[0-9A-Fa-f]+|\.L_[0-9A-Fa-f]+)$"
)
_ADDRESS_SUFFIX_RE = re.compile(r"(?:FUN_|\.L_)([0-9A-Fa-f]+)$")
_CFI_RE = re.compile(r"^\s*\.cfi_", re.IGNORECASE)
_NOP_RE = re.compile(
    r"^\s*(?:(?:rep|repe|repz)\s+)?nop(?:[bwlq])?\b",
    re.IGNORECASE,
)
_BYTE_RE = re.compile(
    r"^\s*\.byte\s+(0x[0-9A-Fa-f]+|\d+)\s*(?:#.*)?$"
)
_CALL_OR_JUMP_RE = re.compile(
    r"^\s*(?:call|callq|jmp|jmpq|ljmp)\b",
    re.IGNORECASE,
)
_AUXILIARY_DIRECTIVE_RE = re.compile(
    r"^\s*\.(?:align|balign|p2align|type|size|globl|global|local|hidden|"
    r"protected|weak)\b",
    re.IGNORECASE,
)


def _strip_plt(text: str) -> str:
    return re.sub(r"@PLT\b", "", text, flags=re.IGNORECASE)


def _symbol_tokens(text: str):
    """Yield symbol-like operands, excluding assembler mnemonics/directives."""
    code = text.split("#", 1)[0]
    for match in _SYMBOL_RE.finditer(code):
        token = match.group(1)
        if match.start() > 0 and code[match.start() - 1] == "%":
            continue
        yield token


def _replace_symbol(text: str, old: str, new: str) -> str:
    pattern = (
        r"(?<![\w.@])"
        + re.escape(old)
        + r"(?![\w.])"
    )
    return re.sub(pattern, new, text)


def _base_symbol(symbol: str) -> str:
    return symbol.split("@", 1)[0]


def _section_is_read_only_data(name: str | None) -> bool:
    if not name:
        return False
    name = name.strip('"')
    return (
        name == ".rodata"
        or name.startswith(".rodata.")
        or name == ".data.rel.ro"
        or name.startswith(".data.rel.ro.")
    )


def _section_is_writable_data(name: str | None) -> bool:
    if not name:
        return False
    name = name.strip('"')
    return (
        name == ".data"
        or name.startswith(".data.")
        or name == ".bss"
        or name.startswith(".bss.")
        or name == ".got"
        or name.startswith(".got.")
        or name == ".tdata"
        or name.startswith(".tdata.")
        or name == ".tbss"
        or name.startswith(".tbss.")
    )


def _is_nop_bytes(data: list[int]) -> bool:
    """Return true when a byte-directive run consists only of x86 NOPs."""
    canonical = {
        bytes.fromhex("90"),
        bytes.fromhex("66 90"),
        bytes.fromhex("0f 1f 00"),
        bytes.fromhex("0f 1f 40 00"),
        bytes.fromhex("0f 1f 44 00 00"),
        bytes.fromhex("66 0f 1f 44 00 00"),
        bytes.fromhex("0f 1f 80 00 00 00 00"),
        bytes.fromhex("0f 1f 84 00 00 00 00 00"),
    }
    long_base = bytes.fromhex("0f 1f 84 00 00 00 00 00")
    for length in range(9, 16):
        canonical.add(
            b"\x66" * (length - len(long_base)) + long_base
        )
        if length >= 10:
            canonical.add(
                b"\x66" * (length - len(long_base) - 1)
                + b"\x2e"
                + long_base
            )

    payload = bytes(data)
    offset = 0
    ordered = sorted(canonical, key=len, reverse=True)
    while offset < len(payload):
        match = next(
            (
                encoding
                for encoding in ordered
                if payload.startswith(encoding, offset)
            ),
            None,
        )
        if match is None:
            return False
        offset += len(match)
    return bool(payload)


def _remove_nops(lines: list[str]):
    output = []
    index = 0
    while index < len(lines):
        if _NOP_RE.match(lines[index]):
            index += 1
            continue

        byte_match = _BYTE_RE.match(lines[index])
        if not byte_match:
            output.append(lines[index])
            index += 1
            continue

        end = index
        values = []
        while end < len(lines):
            match = _BYTE_RE.match(lines[end])
            if not match:
                break
            value = int(match.group(1), 0)
            if not 0 <= value <= 0xFF:
                break
            values.append(value)
            end += 1

        if end == index:
            output.append(lines[index])
            index += 1
            continue

        if not _is_nop_bytes(values):
            output.extend(lines[index:end])
        index = end
    return output


@dataclass(frozen=True)
class _Function:
    name: str
    start: int
    body_start: int
    end: int
    section: str | None
    entry: int | None


class _DDisasmImage:
    """Parsed representation of one complete DDisasm assembly file."""

    def __init__(self, assembly: str):
        self.lines = assembly.splitlines()
        self.line_sections = self._find_line_sections()
        self.functions = self._find_functions()
        self.function_by_name = {
            function.name: function for function in self.functions
        }
        self.function_by_entry = {
            function.entry: function
            for function in self.functions
            if function.entry is not None
        }
        self.labels = self._find_labels()
        self.label_owners = self._find_label_owners()

    def _find_line_sections(self):
        sections = []
        current = None
        shorthand = {
            ".text": ".text",
            ".data": ".data",
            ".bss": ".bss",
            ".rodata": ".rodata",
        }

        for line in self.lines:
            match = _SECTION_RE.match(line)
            if match:
                current = match.group(1).strip('"')
            else:
                token = line.strip()
                if token in shorthand:
                    current = shorthand[token]
                elif token.startswith("# end section "):
                    current = None
            sections.append(current)
        return sections

    def _find_functions(self):
        functions = []
        index = 0

        while index < len(self.lines):
            match = _TYPE_FUNCTION_RE.match(self.lines[index])
            if not match:
                index += 1
                continue

            name = match.group(1)
            label_index = index + 1
            while label_index < len(self.lines):
                label = _LABEL_RE.match(self.lines[label_index])
                if label and label.group(1) == name:
                    break
                if _TYPE_FUNCTION_RE.match(self.lines[label_index]):
                    break
                label_index += 1

            if (
                label_index >= len(self.lines)
                or not (
                    (label := _LABEL_RE.match(self.lines[label_index]))
                    and label.group(1) == name
                )
            ):
                index += 1
                continue

            end = label_index + 1
            while end < len(self.lines):
                size_match = _SIZE_RE.match(self.lines[end])
                if size_match and size_match.group(1) == name:
                    break
                if _TYPE_FUNCTION_RE.match(self.lines[end]):
                    break
                end += 1

            address_match = _ADDRESS_SUFFIX_RE.search(name)
            entry = (
                int(address_match.group(1), 16)
                if address_match
                else None
            )
            functions.append(
                _Function(
                    name=name,
                    start=index,
                    body_start=label_index + 1,
                    end=end,
                    section=self.line_sections[label_index],
                    entry=entry,
                )
            )
            index = max(end + 1, index + 1)

        return functions

    def _find_labels(self):
        labels = {}
        for index, line in enumerate(self.lines):
            match = _LABEL_RE.match(line)
            if match:
                labels[match.group(1)] = index
        return labels

    def _find_label_owners(self):
        owners = {}
        for function in self.functions:
            for index in range(function.body_start - 1, function.end):
                match = _LABEL_RE.match(self.lines[index])
                if match:
                    owners[match.group(1)] = function.name
        return owners

    def select_function(
        self,
        name: str,
        entry: int | None,
    ) -> _Function:
        if entry is not None and entry in self.function_by_entry:
            return self.function_by_entry[entry]
        if name in self.function_by_name:
            return self.function_by_name[name]

        normalized = _strip_plt(name)
        if normalized in self.function_by_name:
            return self.function_by_name[normalized]

        raise ValueError(
            f"DDisasm did not recover function {name!r}"
            + (
                f" at {entry:#x}"
                if entry is not None
                else ""
            )
        )

    def _data_block(self, label: str):
        start = self.labels[label]
        section = self.line_sections[start]
        end = start + 1

        while end < len(self.lines):
            if self.line_sections[end] != section:
                break
            if _LABEL_RE.match(self.lines[end]):
                break
            if _TYPE_FUNCTION_RE.match(self.lines[end]):
                break
            end += 1

        body = []
        for line in self.lines[start + 1:end]:
            stripped = line.strip()
            if (
                not stripped
                or stripped.startswith("#")
                or _CFI_RE.match(line)
                or _AUXILIARY_DIRECTIVE_RE.match(line)
            ):
                continue
            body.append(stripped)
        return body

    def normalize(
        self,
        function: _Function,
        include_constants: bool,
    ):
        raw_body = _remove_nops(
            self.lines[function.body_start:function.end]
        )
        local_labels = []
        aliases = {function.name}

        for line in raw_body:
            match = _LABEL_RE.match(line)
            if not match:
                continue
            label = match.group(1)
            if label.startswith(".L_") and label not in local_labels:
                local_labels.append(label)
            elif self.label_owners.get(label) == function.name:
                aliases.add(label)

        bb_map = {
            label: f"BB_{index}"
            for index, label in enumerate(local_labels, 1)
        }

        function_map = {alias: "func0" for alias in aliases}
        next_function = 1
        constant_order = []
        data_order = []
        address_order = []

        def add_function(symbol: str):
            nonlocal next_function
            if symbol not in function_map:
                function_map[symbol] = f"F_{next_function}"
                next_function += 1

        # Anonymous direct call/tail-call targets are numbered by first use.
        for line in raw_body:
            if not _CALL_OR_JUMP_RE.match(line):
                continue
            for token in _symbol_tokens(line):
                clean = _strip_plt(token)
                if clean in self.function_by_name:
                    target = self.function_by_name[clean]
                    if (
                        target.name == function.name
                        or target.name in aliases
                    ):
                        function_map[target.name] = "func0"
                    elif _ANONYMOUS_FUNCTION_RE.fullmatch(target.name):
                        add_function(target.name)

        # Data objects are numbered by first reference. Dependencies between
        # objects are followed without interpreting their bytes.
        pending_lines = list(raw_body)
        scanned_symbols = set()
        while pending_lines:
            line = pending_lines.pop(0)
            for token in _symbol_tokens(line):
                token = _base_symbol(token)
                if (
                    token in scanned_symbols
                    or token in bb_map
                    or token in function_map
                ):
                    continue
                scanned_symbols.add(token)

                label_index = self.labels.get(token)
                if label_index is None:
                    if re.fullmatch(
                        r"\.L_[0-9A-Fa-f]+(?:_[A-Za-z0-9_]+)?",
                        token,
                    ):
                        address_order.append(token)
                    continue

                owner = self.label_owners.get(token)
                if owner is not None:
                    if owner == function.name:
                        if token not in bb_map:
                            address_order.append(token)
                    else:
                        add_function(token)
                    continue

                section = self.line_sections[label_index]
                if _section_is_read_only_data(section):
                    target_order = constant_order
                elif token.startswith(".L_"):
                    target_order = data_order
                else:
                    continue

                target_order.append(token)
                pending_lines.extend(self._data_block(token))

        const_map = {
            label: f"CONST_{index}"
            for index, label in enumerate(constant_order, 1)
        }
        data_map = {
            label: f"DATA_{index}"
            for index, label in enumerate(data_order, 1)
        }
        address_map = {
            label: f"ADDR_{index}"
            for index, label in enumerate(address_order, 1)
        }

        def rewrite(line: str):
            line = _strip_plt(line)
            replacements = {}
            replacements.update(bb_map)
            replacements.update(function_map)
            replacements.update(const_map)
            replacements.update(data_map)
            replacements.update(address_map)
            for old in sorted(replacements, key=len, reverse=True):
                line = _replace_symbol(line, old, replacements[old])
            return line

        output = ["func0"]
        for line in raw_body:
            stripped = line.strip()
            if (
                not stripped
                or stripped.startswith("#")
                or _CFI_RE.match(line)
                or _AUXILIARY_DIRECTIVE_RE.match(line)
            ):
                continue

            label_match = _LABEL_RE.match(line)
            if label_match:
                label = label_match.group(1)
                if label in aliases:
                    continue
                if label in bb_map:
                    output.append(f"{bb_map[label]}:")
                continue

            output.append("\t" + rewrite(stripped))

        if include_constants and constant_order:
            output.extend(["", "CONSTANTS:"])
            for label in constant_order:
                output.append(f"{const_map[label]}:")
                for line in self._data_block(label):
                    output.append("\t" + rewrite(line))

        if include_constants and data_order:
            output.extend(["", "DATA:"])
            for label in data_order:
                output.append(f"{data_map[label]}:")
                for line in self._data_block(label):
                    output.append("\t" + rewrite(line))

        key_map = {
            "basic_blocks": dict(bb_map),
            "functions": dict(function_map),
            "constants": dict(const_map),
            "data": dict(data_map),
            "addresses": dict(address_map),
        }
        return "\n".join(output), key_map


class DisAssembler:
    """Run DDisasm once per binary and return one normalized function."""

    _memory_cache = {}

    def __init__(
        self,
        data_info: bool = True,
        func_name: str = "func0",
        infer_bound: bool = False,
        ghidra_root: str | None = None,
        func_entry: int | None = None,
        func_ranges=None,
        ddisasm_path: str | None = None,
        cache_dir: str | None = None,
    ):
        self.data_info = data_info
        self.func_name = func_name
        self.infer_bound = infer_bound
        self.func_entry = func_entry
        self.func_ranges = list(func_ranges) if func_ranges else None
        self.ddisasm_path = ddisasm_path
        self.cache_dir = Path(
            cache_dir
            or os.environ.get("PDEC_DDISASM_CACHE_DIR", "")
            or (
                Path(tempfile.gettempdir())
                / f"pdec-ddisasm-{os.getuid()}"
            )
        )

        # Kept as public attributes for callers that inspected the old class.
        self.asm = ""
        self.bb_label_map = {}
        self.key_map = {
            "basic_blocks": {},
            "functions": {},
            "constants": {},
            "data": {},
            "addresses": {},
        }
        self.inferred_func_name = None
        self.inferred_func_entry = None
        self.inferred_func_ranges = []

        # ghidra_root/infer_bound/func_ranges remain accepted so old manifests
        # keep working.  DDisasm owns function recovery and boundaries now.
        del ghidra_root

    def _ddisasm_command(self):
        explicit = self.ddisasm_path or os.environ.get("DDISASM")
        if explicit:
            return [str(Path(explicit).expanduser())]

        executable = shutil.which("ddisasm")
        if executable:
            return [executable]

        try:
            __import__("ddisasm")
        except ImportError as exc:
            raise RuntimeError(
                "DDisasm is required; install the 'ddisasm' package or set "
                "DDISASM=/path/to/ddisasm"
            ) from exc
        return [sys.executable, "-m", "ddisasm"]

    def _cache_key(self, fpath: Path):
        stat = fpath.stat()
        identity = (
            f"{fpath.resolve()}\0{stat.st_dev}\0{stat.st_ino}\0"
            f"{stat.st_size}\0{stat.st_mtime_ns}"
        )
        return hashlib.sha256(identity.encode()).hexdigest()

    def _run_ddisasm(self, fpath: Path):
        fpath = fpath.resolve()
        key = self._cache_key(fpath)
        memory_key = (str(fpath), key)
        cached = self._memory_cache.get(memory_key)
        if cached is not None:
            return cached

        self.cache_dir.mkdir(parents=True, exist_ok=True)
        asm_path = self.cache_dir / f"{key}.asm"
        lock_path = self.cache_dir / f"{key}.lock"

        with lock_path.open("a+b") as lock:
            fcntl.flock(lock.fileno(), fcntl.LOCK_EX)
            if not asm_path.is_file() or asm_path.stat().st_size == 0:
                fd, temporary_name = tempfile.mkstemp(
                    prefix=f"{key}.",
                    suffix=".asm",
                    dir=self.cache_dir,
                )
                os.close(fd)
                temporary_path = Path(temporary_name)
                command = (
                    self._ddisasm_command()
                    + [str(fpath), "--asm", str(temporary_path)]
                )
                try:
                    result = subprocess.run(
                        command,
                        text=True,
                        stdout=subprocess.PIPE,
                        stderr=subprocess.PIPE,
                        check=False,
                        timeout=30,
                    )
                    if result.returncode != 0:
                        detail = (
                            result.stderr.strip()
                            or result.stdout.strip()
                            or "no diagnostic output"
                        )
                        raise RuntimeError(
                            "DDisasm failed with exit code "
                            f"{result.returncode}: {detail}"
                        )
                    if (
                        not temporary_path.is_file()
                        or temporary_path.stat().st_size == 0
                    ):
                        raise RuntimeError(
                            "DDisasm succeeded but produced no assembly"
                        )
                    os.replace(temporary_path, asm_path)
                finally:
                    temporary_path.unlink(missing_ok=True)

            assembly = asm_path.read_text(
                encoding="utf-8",
                errors="replace",
            )

        self._memory_cache[memory_key] = assembly
        return assembly

    def _image(self, fpath: str):
        path = Path(fpath)
        if not path.is_file():
            raise FileNotFoundError(fpath)
        return _DDisasmImage(self._run_ddisasm(path))

    def discover_functions(self, fpath: str):
        image = self._image(fpath)
        discovered = []
        synthetic_entry = -1
        for index, function in enumerate(image.functions):
            entry = function.entry
            if entry is None:
                entry = synthetic_entry
                synthetic_entry -= 1

            next_entry = None
            for candidate in image.functions[index + 1:]:
                if (
                    candidate.section == function.section
                    and candidate.entry is not None
                    and function.entry is not None
                    and candidate.entry > function.entry
                ):
                    next_entry = candidate.entry
                    break

            size = (
                next_entry - function.entry
                if next_entry is not None and function.entry is not None
                else 0
            )
            discovered.append(
                {
                    "name": function.name,
                    "entry": entry,
                    "size": size,
                    "is_thunk": False,
                    "ranges": (
                        [(function.entry, next_entry)]
                        if (
                            function.entry is not None
                            and next_entry is not None
                        )
                        else (
                            [(function.entry, function.entry)]
                            if function.entry is not None
                            else []
                        )
                    ),
                    "boundary_source": "ddisasm",
                }
            )
        return discovered

    def apply(self, fpath: str):
        image = self._image(fpath)
        function = image.select_function(
            self.func_name,
            self.func_entry if self.func_entry is not None else None,
        )
        self.inferred_func_name = function.name
        self.inferred_func_entry = function.entry
        self.inferred_func_ranges = (
            [(function.entry, function.entry)]
            if function.entry is not None
            else []
        )
        self.asm, self.key_map = image.normalize(
            function,
            include_constants=self.data_info,
        )
        self.bb_label_map = dict(self.key_map["basic_blocks"])
        return self.asm

    def decompile_function(self, *args, **kwargs):
        raise NotImplementedError(
            "DisAssembler no longer invokes Ghidra; use a dedicated "
            "decompiler for pseudocode"
        )

    def decompile_functions(self, *args, **kwargs):
        raise NotImplementedError(
            "DisAssembler no longer invokes Ghidra; use a dedicated "
            "decompiler for pseudocode"
        )


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--inp", required=True)
    parser.add_argument("--out", required=True)
    parser.add_argument("--func", default="func0")
    parser.add_argument("--func-entry", type=lambda value: int(value, 0))
    parser.add_argument("--ddisasm")
    parser.add_argument(
        "--infer_bound",
        action="store_true",
        help="Deprecated compatibility option; DDisasm recovers boundaries.",
    )
    parser.add_argument(
        "--ghidra-root",
        help="Deprecated compatibility option; Ghidra is not used.",
    )
    args = parser.parse_args()

    def run_one(in_path: Path, out_path: Path):
        assembly = DisAssembler(
            data_info=True,
            func_name=args.func,
            func_entry=args.func_entry,
            infer_bound=args.infer_bound,
            ddisasm_path=args.ddisasm,
        ).apply(str(in_path))
        out_path.parent.mkdir(parents=True, exist_ok=True)
        out_path.write_text(assembly, encoding="utf-8")

    inp = Path(args.inp)
    out = Path(args.out)
    if inp.is_dir():
        out.mkdir(parents=True, exist_ok=True)
        files = sorted(
            path
            for path in inp.iterdir()
            if path.is_file()
        )
        ok = 0
        failed = 0
        for path in tqdm(files):
            try:
                run_one(path, out / f"{path.name}.s")
                ok += 1
            except Exception as exc:
                failed += 1
                print(f"[FAIL] {path}: {exc}", file=sys.stderr)
        print(f"ok={ok} failed={failed}")
        if failed:
            raise SystemExit(1)
    else:
        run_one(inp, out)


if __name__ == "__main__":
    main()
