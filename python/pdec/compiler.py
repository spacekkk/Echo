import os
import re
import argparse
import tempfile
import subprocess
import shutil

from pdec.utils import *
from pdec.disassembler import DisAssembler
from pdec.configs import *


def strip_preproc_lines(code: str) -> str:
    return re.sub(r"^\s*#.*$", "", code, flags=re.M)


def has_func_def(code: str, name: str) -> bool:
    code = strip_preproc_lines(code)
    pat = re.compile(r"\b" + re.escape(name) + r"\s*\([^;{}]*\)\s*\{", flags=re.S)
    return pat.search(code) is not None


def collect_all_func_names(code: str):
    code = strip_preproc_lines(code)
    return sorted(set(re.findall(r"\bfunc\d+\b", code)), key=lambda x: int(x[4:]))


def collect_missing_func_names(code: str):
    code = strip_preproc_lines(code)
    names = collect_all_func_names(code)
    out = []
    for name in names:
        if name == "func0":
            continue
        if has_func_def(code, name):
            continue
        out.append(name)
    return out


def extract_undefined_func_names(stderr: str):
    names = re.findall(r"undefined reference to [`'](func\d+)[`']", stderr)
    return sorted(set(names), key=lambda x: int(x[4:]))


def build_main_code(code: str) -> str:
    return code.rstrip() + "\n\nint main(void) {\n    return 0;\n}\n"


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


class Compiler:
    def __init__(self, data_info: bool = True):
        self.disassembler = DisAssembler(data_info)

    def infer_cfg(self, code: str):
        config = Config()
        config.from_code(code)
        return config.get_compiler_bin(), config.flags

    def apply(self, code: str, config: Config, out_path: str = None):
        if code is None:
            print("[Compiler] code is None")
            return None

        compiler = config.get_compiler_bin()
        flags = list(config.flags) if config.flags is not None else []

        asm = None

        with tempfile.TemporaryDirectory() as workdir:
            c_path = os.path.join(workdir, "task.c")
            s_path = os.path.join(workdir, "stub.S")
            bin_path = os.path.join(workdir, "task.out")

            linked_code = build_main_code(code)
            all_funcs = collect_all_func_names(code)
            all_funcs += "main"
            missing_funcs = collect_missing_func_names(code)

            with open(c_path, "w") as f:
                f.write(linked_code)

            def try_link(funcs):
                with open(s_path, "w") as f:
                    f.write(build_stub_asm(funcs))
                cmd = [compiler] + flags + [c_path, s_path, "-lm", "-o", bin_path]
                res = subprocess.run(cmd, capture_output=True, text=True)
                return cmd, res

            cmd, res = try_link(missing_funcs)
            if res.returncode != 0:
                extra = extract_undefined_func_names(res.stderr)
                extra = [x for x in extra if x != "func0" and x not in missing_funcs]
                if extra:
                    missing_funcs.extend(extra)
                    missing_funcs.sort(key=lambda x: int(x[4:]))
                    cmd, res = try_link(missing_funcs)

            if res.returncode != 0 or not os.path.exists(bin_path):
              # print("[Compiler] link failed")
              # print("cmd:", " ".join(cmd))
              # print("missing stubs:", missing_funcs)
              # if res.stdout:
              #     print("[stdout]")
              #     print(res.stdout)
              # if res.stderr:
              #     print("[stderr]")
              #     print(res.stderr)
                return None

            strip_cmd = ["strip", "--strip-all"]
            for fn in all_funcs:
                strip_cmd += ["-K", fn]
            strip_cmd.append(bin_path)

            strip_res = subprocess.run(strip_cmd, capture_output=True, text=True)
            if strip_res.returncode != 0:
              # print("[Compiler] strip failed")
              # print("cmd:", " ".join(strip_cmd))
              # if strip_res.stdout:
              #     print("[stdout]")
              #     print(strip_res.stdout)
              # if strip_res.stderr:
              #     print("[stderr]")
              #     print(strip_res.stderr)
                return None

            if out_path is not None:
                out_dir = os.path.dirname(os.path.abspath(out_path))
                if out_dir:
                    os.makedirs(out_dir, exist_ok=True)
                shutil.copyfile(bin_path, out_path)

            try:
                asm = self.disassembler.apply(bin_path)
            except Exception as ex:
              # print("[Compiler] disassemble failed")
              # print(ex)
                return None

        return asm


class Sample:
    def __init__(self, code: str, config: Config, asm: str, dist: float):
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
    if pred != None:
        try:
            pred_asm = compiler.apply(pred, config)
        except Exception as ex:
            print("[compile_] exception")
            print(ex)
            pred_asm = None
    else:
        pred_asm = None

    if pred_asm is not None:
        dist = round(edit_dist(gt_asm, pred_asm), 4)
    else:
        dist = 1

    sample = Sample(pred, config, pred_asm, dist)
    return sample


def compile_codes(args, n_proc=32, timeout=30):
    if n_proc == 1:
        res = []
        for arg in tqdm(args):
            res.append(compile_(arg))
    else:
        res = safe_run(n_proc, compile_, args, timeout=timeout)
    return res


if __name__ == "__main__":
    argparser = argparse.ArgumentParser()
    argparser.add_argument("-i", type=str, required=True)
    argparser.add_argument("-o", type=str, default=None)
    args = argparser.parse_args()

    compiler = Compiler()
    config = Config(compiler="gcc-12", flags=["-O3"])

    with open(args.i, "r") as f:
        code = f.read()

    asm = compiler.apply(code, config, out_path=args.o)
    print(asm)