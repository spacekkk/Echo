import os
import re
import argparse
import tempfile
import subprocess
import shutil
import struct

from pdec.utils import *
from pdec.disassembler import DisAssembler
from pdec.configs import *


def strip_preproc_lines(code: str) -> str:
    return re.sub(r"^\s*#.*$", "", code, flags=re.M)


def strip_gnu_attributes(code: str) -> str:
    """Remove balanced GNU ``__attribute__(...)`` annotations.

    A regular expression is insufficient here because attributes normally
    contain nested parentheses, for example ``__attribute__((used))``.
    Preserve newlines so later diagnostics still refer to the right lines.
    """
    marker = re.compile(r"\b__attribute__\s*\(")
    output = []
    cursor = 0

    while match := marker.search(code, cursor):
        output.append(code[cursor:match.start()])
        depth = 0
        end = match.end() - 1
        while end < len(code):
            if code[end] == "(":
                depth += 1
            elif code[end] == ")":
                depth -= 1
                if depth == 0:
                    end += 1
                    break
            end += 1

        if depth != 0:
            # Leave a malformed annotation untouched rather than deleting the
            # remainder of the prediction.
            output.append(code[match.start():])
            cursor = len(code)
            break

        annotation = code[match.start():end]
        output.append("".join("\n" if ch == "\n" else " " for ch in annotation))
        cursor = end

    output.append(code[cursor:])
    return "".join(output)


def has_func_def(code: str, name: str) -> bool:
    code = strip_preproc_lines(code)
    pat = re.compile(
        r"\b" + re.escape(name) + r"\s*\([^;{}]*\)\s*\{",
        flags=re.S,
    )
    return pat.search(code) is not None


def collect_defined_func_names(code: str):
    """Collect source-defined functions in source order.

    This intentionally operates on the prediction rather than assuming its
    entry function is named ``func0``.  Preprocessor lines, comments, and
    string/character literals are removed before matching.
    """
    code = strip_preproc_lines(code)
    code = re.sub(
        r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
        " ",
        code,
        flags=re.DOTALL,
    )
    code = strip_gnu_attributes(code)
    keywords = {"if", "for", "while", "switch", "return", "sizeof"}
    names = []
    pattern = re.compile(
        r"\b([A-Za-z_]\w*)\s*\([^;{}]*\)\s*\{",
        flags=re.DOTALL,
    )
    for match in pattern.finditer(code):
        name = match.group(1)
        if name in keywords or name == "main" or name in names:
            continue
        names.append(name)
    return names


def infer_entry_func_name(code: str) -> str | None:
    """Infer the prediction's entry function without requiring ``func0``."""
    names = collect_defined_func_names(code)
    if "func0" in names:
        return "func0"
    return names[0] if names else None


def collect_all_func_names(code: str):
    code = strip_preproc_lines(code)
    return sorted(
        set(re.findall(r"\bfunc\d+\b", code)),
        key=lambda x: int(x[4:]),
    )


def collect_missing_func_names(code: str, entry_func: str = "func0"):
    code = strip_preproc_lines(code)
    names = collect_all_func_names(code)
    out = []

    for name in names:
        if name == entry_func:
            continue
        if has_func_def(code, name):
            continue
        out.append(name)

    return out


def extract_undefined_func_names(stderr: str):
    names = re.findall(
        r"undefined reference to [`'](func\d+)[`']",
        stderr,
    )
    return sorted(
        set(names),
        key=lambda x: int(x[4:]),
    )


def build_main_code(code: str) -> str:
    return (
        code.rstrip()
        + "\n\n"
        + "int main(void) {\n"
        + "    return 0;\n"
        + "}\n"
    )


def build_stub_asm(func_names):
    lines = [".text"]

    for name in func_names:
        lines += [
            f".globl {name}",
            f".type {name}, @function",
            f"{name}:",
            "    xorl %eax, %eax",
            "    ret",
            f".size {name}, .-{name}",
            "",
        ]

    return "\n".join(lines)


def zero_elf_symbol_size(
    elf_path: str,
    symbol_name: str,
) -> int:
    """
    Set st_size=0 for every ELF symbol named symbol_name.

    Supports:
      - ELF32 and ELF64
      - little-endian and big-endian
      - SHT_SYMTAB and SHT_DYNSYM

    Returns:
        Number of symbol-table entries modified.
    """
    with open(elf_path, "rb") as f:
        data = bytearray(f.read())

    if len(data) < 16 or data[:4] != b"\x7fELF":
        raise ValueError(f"not an ELF file: {elf_path}")

    elf_class = data[4]
    elf_data = data[5]

    if elf_class not in (1, 2):
        raise ValueError(
            f"unsupported ELF class {elf_class}: {elf_path}"
        )

    if elf_data == 1:
        endian = "<"
    elif elf_data == 2:
        endian = ">"
    else:
        raise ValueError(
            f"unsupported ELF byte order {elf_data}: {elf_path}"
        )

    if elf_class == 2:
        # ELF64 header fields.
        e_shoff = struct.unpack_from(
            endian + "Q",
            data,
            0x28,
        )[0]
        e_shentsize = struct.unpack_from(
            endian + "H",
            data,
            0x3A,
        )[0]
        e_shnum = struct.unpack_from(
            endian + "H",
            data,
            0x3C,
        )[0]

        section_header_fmt = endian + "IIQQQQIIQQ"
        expected_shentsize = 64

        symbol_fmt = endian + "IBBHQQ"
        expected_symbol_size = 24
        symbol_size_field_offset = 16
        symbol_size_fmt = endian + "Q"
    else:
        # ELF32 header fields.
        e_shoff = struct.unpack_from(
            endian + "I",
            data,
            0x20,
        )[0]
        e_shentsize = struct.unpack_from(
            endian + "H",
            data,
            0x2E,
        )[0]
        e_shnum = struct.unpack_from(
            endian + "H",
            data,
            0x30,
        )[0]

        section_header_fmt = endian + "IIIIIIIIII"
        expected_shentsize = 40

        symbol_fmt = endian + "IIIBBH"
        expected_symbol_size = 16
        symbol_size_field_offset = 8
        symbol_size_fmt = endian + "I"

    if e_shoff == 0 or e_shnum == 0:
        raise ValueError(
            f"ELF file has no section-header table: {elf_path}"
        )

    if e_shentsize < expected_shentsize:
        raise ValueError(
            "unexpected ELF section-header size "
            f"{e_shentsize}: {elf_path}"
        )

    section_headers = []

    for index in range(e_shnum):
        offset = e_shoff + index * e_shentsize

        if offset + expected_shentsize > len(data):
            raise ValueError(
                f"truncated ELF section table: {elf_path}"
            )

        fields = struct.unpack_from(
            section_header_fmt,
            data,
            offset,
        )

        section_headers.append({
            "type": fields[1],
            "offset": fields[4],
            "size": fields[5],
            "link": fields[6],
            "entsize": fields[9],
        })

    modified = 0

    # ELF section types:
    #   SHT_SYMTAB = 2
    #   SHT_DYNSYM = 11
    for section in section_headers:
        if section["type"] not in (2, 11):
            continue

        symbol_table_offset = section["offset"]
        symbol_table_size = section["size"]
        symbol_entry_size = section["entsize"]

        if symbol_entry_size == 0:
            symbol_entry_size = expected_symbol_size

        if symbol_entry_size < expected_symbol_size:
            continue

        string_table_index = section["link"]
        if string_table_index >= len(section_headers):
            continue

        string_section = section_headers[string_table_index]
        string_table_offset = string_section["offset"]
        string_table_size = string_section["size"]

        if (
            string_table_offset + string_table_size
            > len(data)
        ):
            continue

        string_table = data[
            string_table_offset:
            string_table_offset + string_table_size
        ]

        symbol_count = (
            symbol_table_size // symbol_entry_size
        )

        for symbol_index in range(symbol_count):
            symbol_offset = (
                symbol_table_offset
                + symbol_index * symbol_entry_size
            )

            if (
                symbol_offset + expected_symbol_size
                > len(data)
            ):
                break

            symbol_fields = struct.unpack_from(
                symbol_fmt,
                data,
                symbol_offset,
            )

            st_name = symbol_fields[0]

            if st_name >= len(string_table):
                continue

            name_end = string_table.find(
                b"\x00",
                st_name,
            )

            if name_end == -1:
                continue

            name = bytes(
                string_table[st_name:name_end]
            ).decode(
                "utf-8",
                errors="replace",
            )

            if name != symbol_name:
                continue

            size_offset = (
                symbol_offset
                + symbol_size_field_offset
            )

            old_size = struct.unpack_from(
                symbol_size_fmt,
                data,
                size_offset,
            )[0]

            struct.pack_into(
                symbol_size_fmt,
                data,
                size_offset,
                0,
            )

            modified += 1

            print(
                f"[ELF] set {symbol_name}.st_size "
                f"from {old_size} to 0"
            )

    if modified == 0:
        raise ValueError(
            f"cannot find ELF symbol {symbol_name!r} "
            f"in {elf_path}"
        )

    with open(elf_path, "wb") as f:
        f.write(data)

    return modified


class CompilationError(RuntimeError):
    def __init__(
        self,
        stage: str,
        message: str,
        command=None,
        stdout: str = "",
        stderr: str = "",
    ):
        super().__init__(message)
        self.stage = stage
        self.command = list(command) if command else []
        self.stdout = stdout or ""
        self.stderr = stderr or ""


class Compiler:
    def __init__(
        self,
        data_info: bool = True,
        infer_bound: bool = False,
    ):
        self.data_info = data_info
        self.infer_bound = infer_bound
        # Compatibility for callers that use Compiler as a holder for a
        # general-purpose disassembler.  apply() creates a per-prediction
        # disassembler with the inferred entry name instead.
        self.disassembler = DisAssembler(
            data_info=data_info,
            func_name="func0",
            infer_bound=infer_bound,
        )

    def infer_cfg(self, code: str):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags

    def apply(
        self,
        code: str,
        config: Config,
        out_path: str = None,
        strip_all: bool = False,
        raise_on_error: bool = False,
    ):
        def fail(stage, message, command=None, result=None):
            error = CompilationError(
                stage=stage,
                message=message,
                command=command,
                stdout=getattr(result, "stdout", ""),
                stderr=getattr(result, "stderr", ""),
            )
            if raise_on_error:
                raise error
            return None

        if code is None:
            print("[Compiler] code is None")
            return fail("input", "code is None")

        entry_func = infer_entry_func_name(code)
        if entry_func is None:
            return fail(
                "input",
                "cannot identify a source-defined entry function",
            )

        compiler = config.get_compiler_bin()
        flags = (
            list(config.flags)
            if config.flags is not None
            else []
        )

        asm = None

        with tempfile.TemporaryDirectory() as workdir:
            c_path = os.path.join(workdir, "task.c")
            s_path = os.path.join(workdir, "stub.S")
            bin_path = os.path.join(workdir, "task.out")

            linked_code = build_main_code(code)

            all_funcs = collect_all_func_names(code)
            all_funcs.append(entry_func)
            all_funcs.append("main")
            all_funcs = sorted(set(all_funcs))

            missing_funcs = collect_missing_func_names(code, entry_func)

            with open(c_path, "w", encoding="utf-8") as f:
                f.write(linked_code)

            def try_link(funcs):
                with open(
                    s_path,
                    "w",
                    encoding="utf-8",
                ) as f:
                    f.write(build_stub_asm(funcs))

                cmd = (
                    [compiler]
                    + flags
                    + [
                        c_path,
                        s_path,
                        "-lm",
                        "-o",
                        bin_path,
                    ]
                )

                res = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                )
                return cmd, res

            try:
                cmd, res = try_link(missing_funcs)
            except Exception as exc:
                return fail("compile", str(exc))

            if res.returncode != 0:
                extra = extract_undefined_func_names(
                    res.stderr
                )
                extra = [
                    name
                    for name in extra
                    if (
                        name != entry_func
                        and name not in missing_funcs
                    )
                ]

                if extra:
                    missing_funcs.extend(extra)
                    missing_funcs = sorted(
                        set(missing_funcs),
                        key=lambda x: int(x[4:]),
                    )
                    try:
                        cmd, res = try_link(missing_funcs)
                    except Exception as exc:
                        return fail("compile", str(exc))

            if (
                res.returncode != 0
                or not os.path.exists(bin_path)
            ):
                return fail(
                    "compile",
                    f"compiler exited with status {res.returncode}",
                    command=cmd,
                    result=res,
                )

            strip_cmd = [
                "strip",
                "--strip-all",
            ]

            if strip_all:
                # Keep the inferred entry name and address so the disassembler
                # can locate the target function. Its st_size is
                # cleared immediately after stripping, so Ghidra
                # must infer the end boundary.
                strip_cmd += [
                    "-K",
                    entry_func,
                ]
                all_funcs = [entry_func]
            else:
                # Preserve all generated function names and main.
                for fn in all_funcs:
                    strip_cmd += [
                        "-K",
                        fn,
                    ]

            strip_cmd.append(bin_path)

            strip_res = subprocess.run(
                strip_cmd,
                capture_output=True,
                text=True,
            )

            if strip_res.returncode != 0:
                return fail(
                    "strip",
                    f"strip exited with status {strip_res.returncode}",
                    command=strip_cmd,
                    result=strip_res,
                )

            if strip_all:
                try:
                    zero_elf_symbol_size(bin_path, entry_func)
                except Exception as ex:
                    print(
                        "[Compiler] failed to clear "
                        f"{entry_func}.st_size"
                    )
                    print(ex)
                    return fail(
                        "elf",
                        f"failed to clear {entry_func}.st_size: {ex}",
                    )

            if out_path is not None:
                out_dir = os.path.dirname(
                    os.path.abspath(out_path)
                )
                if out_dir:
                    os.makedirs(
                        out_dir,
                        exist_ok=True,
                    )

                shutil.copyfile(
                    bin_path,
                    out_path,
                )

            try:
                asm = DisAssembler(
                    data_info=self.data_info,
                    func_name=entry_func,
                    infer_bound=self.infer_bound,
                ).apply(bin_path)
            except Exception as exc:
                print(str(exc))
                return fail(
                    "disassemble",
                    f"failed to disassemble recompiled binary: {exc}",
                )

        return asm


class Sample:
    def __init__(
        self,
        code: str,
        config: Config,
        asm: str,
        dist: float,
    ):
        self.code = code
        self.config = config
        self.asm = asm
        self.dist = dist

    def __str__(self):
        return (
            self.config.to_str()
            + config_end_token
            + self.code
        )

    def __repr__(self):
        return self.__str__()


def compile_(tup):
    gt_asm, pred, config = tup
    compiler = Compiler()

    if pred is not None:
        try:
            pred_asm = compiler.apply(
                pred,
                config,
            )
        except Exception as ex:
            print("[compile_] exception")
            print(ex)
            pred_asm = None
    else:
        pred_asm = None

    if pred_asm is not None:
        dist = round(
            edit_dist(
                gt_asm,
                pred_asm,
            ),
            4,
        )
    else:
        dist = 1

    sample = Sample(
        pred,
        config,
        pred_asm,
        dist,
    )
    return sample


def compile_codes(
    args,
    n_proc=32,
    timeout=30,
):
    if n_proc == 1:
        res = []
        for arg in tqdm(args):
            res.append(compile_(arg))
    else:
        res = safe_run(
            n_proc,
            compile_,
            args,
            timeout=timeout,
        )

    return res


def main():
    argparser = argparse.ArgumentParser()
    argparser.add_argument(
        "-i",
        type=str,
        required=True,
    )
    argparser.add_argument(
        "-o",
        type=str,
        default=None,
    )
    argparser.add_argument(
        "--strip-all",
        action="store_true",
        help=(
            "Keep only func0, then set func0.st_size to 0. "
            "This preserves the target entry/name while hiding "
            "its ground-truth end boundary."
        ),
    )
    argparser.add_argument(
        "--infer-bound",
        action="store_true",
        help=(
            "Ask DisAssembler to use Ghidra to infer func0's "
            "function boundary."
        ),
    )
    args = argparser.parse_args()

    compiler = Compiler(
        infer_bound=args.infer_bound,
    )
    config = Config(
        compiler="gcc-12",
        flags=["-O3"],
    )

    with open(
        args.i,
        "r",
        encoding="utf-8",
    ) as f:
        code = f.read()

    asm = compiler.apply(
        code,
        config,
        out_path=args.o,
        strip_all=args.strip_all,
    )
    print(asm)


if __name__ == "__main__":
    main()
