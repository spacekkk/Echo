import os
import sys
import shlex
import shutil
import argparse
import tempfile
import subprocess

from echo.utils import *
from echo.disassembler import DisAssembler
from echo.configs import *


def run(cmd):
    timeout = float(os.environ.get("ECHO_COMPILER_TIMEOUT", "10"))
    return subprocess.run(
        cmd,
        capture_output=True,
        text=True,
        timeout=timeout,
    )


def normalize_flags(flags):
    out = []
    for x in flags or []:
        out += shlex.split(x) if isinstance(x, str) else [str(x)]
    return out


def read_symbols(path):
    """Read symbols from compiler-generated ELF object."""
    res = run(["readelf", "-Ws", path])
    if res.returncode:
        raise RuntimeError(res.stderr)

    symbols = []

    for line in res.stdout.splitlines():
        line = line.strip()
        if ":" not in line:
            continue

        idx, rest = line.split(":", 1)
        if not idx.strip().isdigit():
            continue

        # Value Size Type Bind Vis Ndx Name
        f = rest.split(None, 6)
        if len(f) < 7:
            continue

        try:
            size = int(f[1])
        except ValueError:
            continue

        symbols.append({
            "name": f[6].strip(),
            "size": size,
            "type": f[2],
            "bind": f[3],
            "section": f[5],
        })

    return symbols


def defined_functions(symbols):
    return sorted({
        s["name"]
        for s in symbols
        if s["type"] == "FUNC"
        and s["section"] != "UND"
        and s["name"]
    })


def undefined_symbols(symbols):
    return {
        s["name"]
        for s in symbols
        if s["section"] == "UND"
        and s["name"]
    }


def relocation_function_symbols(path):
    """Return undefined symbols used by direct call relocations."""
    res = run(["readelf", "-Wr", path])
    if res.returncode:
        return set()
    names = set()
    for line in res.stdout.splitlines():
        fields = line.split()
        if "R_X86_64_PLT32" not in fields:
            continue
        index = fields.index("R_X86_64_PLT32")
        if len(fields) > index + 2:
            names.add(fields[index + 2].split("+")[0])
    return names


def extract_linker_undefined(stderr):
    """Parse GNU ld undefined-reference diagnostics."""
    marker = "undefined reference to "
    names = set()

    for line in stderr.splitlines():
        if marker not in line:
            continue

        s = line.split(marker, 1)[1].strip()
        if not s:
            continue

        if s[0] in "`'\"":
            closing = "'" if s[0] == "`" else s[0]
            s = s[1:]
            pos = s.find(closing)
            if pos >= 0:
                s = s[:pos]
        else:
            s = s.split()[0]

        if s:
            names.add(s)

    return sorted(names)


def build_stub_asm(function_names, object_names=()):
    lines = [".text"]

    for name in sorted(set(function_names)):
        lines += [
            "",
            f".globl {name}",
            f".type {name}, @function",
            f"{name}:",
            "    xorl %eax, %eax",
            "    ret",
            f".size {name}, .-{name}",
        ]

    if object_names:
        lines += ["", ".bss", ".balign 8"]
    for name in sorted(set(object_names)):
        lines += [
            "",
            f".globl {name}",
            f".type {name}, @object",
            f"{name}:",
            "    .zero 8",
            f".size {name}, 8",
        ]

    return "\n".join(lines) + "\n"


def build_final_code(code, has_main):
    if has_main:
        return code.rstrip() + "\n"

    return (
        code.rstrip()
        + "\n\n"
        + "int main(void) { return 0; }\n"
    )


class CompilationError(RuntimeError):
    def __init__(self, stage, message, command=None, stdout="", stderr=""):
        super().__init__(message)
        self.stage = stage
        self.command = list(command or [])
        self.stdout = stdout or ""
        self.stderr = stderr or ""


class Compiler:
    def __init__(self, data_info=True, infer_bound=False):
        self.data_info = data_info
        self.infer_bound = infer_bound
        # Benchmark evaluators use this persistent instance to normalize the
        # ground-truth binary.  ``apply`` creates a function-specific
        # DisAssembler separately after discovering the prediction's symbol.
        self.disassembler = DisAssembler(
            data_info=data_info,
            infer_bound=infer_bound,
        )

    def infer_cfg(self, code):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags

    def apply(
        self,
        code,
        config,
        out_path=None,
        strip=True,
        raise_on_error=False,
    ):
        def fail(stage, msg, cmd=None, res=None):
            err = CompilationError(
                stage,
                msg,
                cmd,
                getattr(res, "stdout", ""),
                getattr(res, "stderr", ""),
            )

          # print(f"[Compiler:{stage}] {msg}", file=sys.stderr)

          # if err.command:
          #     print(
          #         "[Compiler] command:",
          #         " ".join(shlex.quote(x) for x in err.command),
          #         file=sys.stderr,
          #     )

          # if err.stderr:
          #     print(err.stderr, file=sys.stderr)

            if raise_on_error:
                raise err

            return None

        if code is None:
            return fail("input", "code is None")

        compiler = config.get_compiler_bin()
        flags = normalize_flags(config.flags)

        with tempfile.TemporaryDirectory() as wd:
            inspect_c = os.path.join(wd, "inspect.c")
            inspect_o = os.path.join(wd, "inspect.o")
            task_c = os.path.join(wd, "task.c")
            stub_s = os.path.join(wd, "stub.S")
            bin_path = os.path.join(wd, "task.out")

            # --------------------------------------------------
            # 1. Temporary object: only for symbol discovery.
            # --------------------------------------------------
            with open(inspect_c, "w", encoding="utf-8") as f:
                f.write(code.rstrip() + "\n")

            cmd = [
                compiler,
                *flags,
                "-c",
                inspect_c,
                "-o",
                inspect_o,
            ]
            res = run(cmd)

            if res.returncode:
                return fail("compile", "failed to compile C", cmd, res)

            try:
                symbols = read_symbols(inspect_o)
            except Exception as exc:
                return fail("elf", str(exc))

            funcs = defined_functions(symbols)
            undefs = undefined_symbols(symbols)
            function_undefs = relocation_function_symbols(inspect_o)

            if "func0" in funcs:
                entry_func = "func0"
            else:
                candidates = [x for x in funcs if x != "main"]

                if not candidates:
                    return fail(
                        "input",
                        "cannot identify entry function",
                    )

                entry_func = candidates[0]

            # --------------------------------------------------
            # 2. Final source.
            # --------------------------------------------------
            with open(task_c, "w", encoding="utf-8") as f:
                f.write(
                    build_final_code(
                        code,
                        has_main="main" in funcs,
                    )
                )

            # --------------------------------------------------
            # 3. First direct compile/link without stubs.
            # --------------------------------------------------
            with open(stub_s, "w", encoding="utf-8") as f:
                f.write(".text\n")

            cmd = [
                compiler,
                *flags,
                task_c,
                stub_s,
                "-lm",
                "-o",
                bin_path,
            ]
            res = run(cmd)

            # --------------------------------------------------
            # 4. Stub only symbols normal linker cannot resolve.
            # --------------------------------------------------
            if res.returncode:
                missing = [
                    x
                    for x in extract_linker_undefined(res.stderr)
                    if x in undefs
                ]

                if not missing:
                    return fail("link", "link failed", cmd, res)

                with open(stub_s, "w", encoding="utf-8") as f:
                    missing_functions = [
                        name for name in missing if name in function_undefs
                    ]
                    missing_objects = [
                        name for name in missing if name not in function_undefs
                    ]
                    f.write(build_stub_asm(
                        missing_functions,
                        missing_objects,
                    ))

                cmd = [
                    compiler,
                    *flags,
                    task_c,
                    stub_s,
                    "-lm",
                    "-o",
                    bin_path,
                ]
                res = run(cmd)

                if res.returncode:
                    return fail(
                        "link",
                        "link failed after stubbing",
                        cmd,
                        res,
                    )

            # --------------------------------------------------
            # 5. IMPORTANT:
            #
            # Target Mirai is stripped, so pred must also hide
            # source-level data/function symbols.
            #
            # Keep ONLY entry_func so DisAssembler can select it.
            # Do NOT keep OBJECT symbols.
            # --------------------------------------------------
            if strip:
                cmd = [
                    "strip",
                    "--strip-all",
                    "-K",
                    entry_func,
                    bin_path,
                ]

                res = run(cmd)

                if res.returncode:
                    return fail("strip", "strip failed", cmd, res)

            # --------------------------------------------------
            # 6. Optional ELF output.
            # --------------------------------------------------
            if out_path:
                out_dir = os.path.dirname(
                    os.path.abspath(out_path)
                )
                if out_dir:
                    os.makedirs(out_dir, exist_ok=True)

                shutil.copyfile(bin_path, out_path)

            # --------------------------------------------------
            # 7. DDisasm normalization.
            # --------------------------------------------------
            try:
                return DisAssembler(
                    data_info=self.data_info,
                    func_name=entry_func,
                    infer_bound=self.infer_bound,
                ).apply(bin_path)

            except Exception as exc:
                return fail(
                    "disassemble",
                    f"failed to disassemble: {exc}",
                )


class Sample:
    def __init__(self, code, config, asm, dist):
        self.code = code
        self.config = config
        self.asm = asm
        self.dist = dist

    def __str__(self):
        return self.config.to_str() + config_end_token + self.code

    def __repr__(self):
        return self.__str__()


def compile_(tup):
    gt_asm, pred, config = tup
    compiler = Compiler()

    if pred is None:
        pred_asm = None
    else:
        try:
            pred_asm = compiler.apply(pred, config)
        except Exception as exc:
            print("[compile_] exception:", exc, file=sys.stderr)
            pred_asm = None

    dist = (
        round(edit_dist(gt_asm, pred_asm), 4)
        if pred_asm is not None
        else 1
    )

    return Sample(pred, config, pred_asm, dist)


def compile_codes(args, n_proc=32, timeout=30):
    if n_proc == 1:
        return [compile_(x) for x in tqdm(args)]

    return safe_run(
        n_proc,
        compile_,
        args,
        timeout=timeout,
    )


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument("-i", required=True)
    parser.add_argument("-o", default=None)

    parser.add_argument(
        "--no-strip",
        action="store_true",
    )

    parser.add_argument(
        "--infer-bound",
        action="store_true",
    )

    args = parser.parse_args()

    with open(args.i, encoding="utf-8") as f:
        code = f.read()

    config = Config()

    try:
        config.from_code(code)
    except Exception:
        config = Config(
            compiler="gcc-8",
            flags=["-O2"],
        )

    asm = Compiler(
        infer_bound=args.infer_bound,
    ).apply(
        code,
        config,
        out_path=args.o,
        strip=not args.no_strip,
    )

    if asm is not None:
        print(asm)


if __name__ == "__main__":
    main()
