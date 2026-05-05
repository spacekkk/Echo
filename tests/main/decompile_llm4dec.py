import os
import logging
logging.disable(logging.INFO)
import warnings
warnings.simplefilter(action="ignore", category=FutureWarning)
import json
import time
import argparse
import subprocess
import shlex
from tqdm import tqdm
import shutil

from pdec.disassembler import DisAssembler
from pdec.utils import *
from pdec.model import PDecModel
from pdec.configs import Config
from pdec.compiler import *
from pdec.decompiler import Decompiler


servers = {
    "llm4dec-1.3b-v1.5": "http://10.200.198.55:8000",
    "llm4dec-1.3b-v2": "http://10.200.240.50:8000",
    "llm4dec-6.7b-v1.5": "http://10.200.240.51:8000",
    "llm4dec-6.7b-v2": "http://10.200.198.50:8000",
}


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def sanitize_flag_for_filename(flag_string: str) -> str:
    parts = shlex.split(flag_string)
    if not parts:
        return "default"

    safe_parts = []
    for part in parts:
        part = part.lstrip("-")
        part = part.replace("/", "_")
        part = part.replace("=", "-")
        part = part.replace(" ", "_")
        safe_parts.append(part)

    return "_".join(safe_parts)


def llm4dec_disam(
    bin_path,
    func_name="func0",
    compiler="gcc-12",
    compiler_flag="-O3",
):
    """
    Generate LLM4Decompile-style assembly input.

    compiler is a PDec compiler name, e.g., "gcc-12".
    The actual compiler executable/path is resolved by name2compiler[compiler].
    """
    opt_state = sanitize_flag_for_filename(compiler_flag)

    file_name = bin_path.replace(".o", "").replace(".binary", ".c")
    output_file = f"{file_name}_{opt_state}"
    input_file = f"{file_name}.c"

    compiler_flags = shlex.split(compiler_flag)

    if compiler not in name2compiler:
        raise ValueError(
            f"Unknown compiler name: {compiler}. "
            f"Available compilers: {sorted(name2compiler.keys())}"
        )

    compiler_path = name2compiler[compiler]

    compile_command = [
        compiler_path,
        "-o",
        f"{output_file}.o",
        "-c",
        input_file,
        *compiler_flags,
        "-lm",
    ]

    subprocess.run(compile_command, check=True)

    with open(f"{output_file}.s", "w") as f:
        subprocess.run(
            ["objdump", "-d", f"{output_file}.o"],
            stdout=f,
            check=True,
        )

    with open(f"{output_file}.s") as f:
        asm = f.read()

        if f"<{func_name}>:" not in asm:
            raise ValueError(f"Cannot find function {func_name} in disassembly.")

        asm = (
            f"<{func_name}>:"
            + asm.split(f"<{func_name}>:")[-1].split("\n\n")[0]
        )

        asm_clean = ""
        asm_sp = asm.split("\n")
        for tmp in asm_sp:
            if len(tmp.split("\t")) < 3 and "00" in tmp:
                continue

            idx = min(len(tmp.split("\t")) - 1, 2)
            tmp_asm = "\t".join(tmp.split("\t")[idx:])
            tmp_asm = tmp_asm.split("#")[0].strip()
            asm_clean += tmp_asm + "\n"

    return asm_clean.strip()


def dec(bench_dir, name, repeat, rounds):
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    config, default_cc, default_cc_flag, default_cc_flags = get_default_config()

    print(f"[config] DEFAULT_CC      = {default_cc}")
    print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
    print(f"[config] parsed flags    = {default_cc_flags}")
    print(f"[config] compiler path   = {name2compiler.get(default_cc, default_cc)}")

    before = "# This is the assembly code:\n"
    after = "\n# What is the source code?\n"

    if "v1.5" in name:
        asms = [
            llm4dec_disam(
                p,
                compiler=default_cc,
                compiler_flag=default_cc_flag,
            )
            for p in tqdm(bin_paths)
        ]
        priors = [None] * len(asms)
        prompts = [before + a + after for a in asms] * repeat
    else:
        priors = []
        for path in bin_paths:
            prior_path = path.replace(".binary", ".prior").replace(".o", ".c")
            with open(prior_path, "r") as f:
                priors.append(f.read())
        prompts = [before + a.strip() + after for a in priors] * repeat

    names = task_names * repeat

    disasm = DisAssembler()
    pdec_asms = [disasm.apply(x) for x in tqdm(bin_paths)]

    print("Querying model ...")

    server = servers[name]
    decompiler = Decompiler(server=server, model_name=name, n_gpus=8)
    decompiler.set_tasks(task_names, pdec_asms, config)
    decompiler.apply_external(
        names,
        prompts,
        config,
        n_repeats=repeat,
        rounds=rounds,
        temperature=0.0,
    )

    os.makedirs("records", exist_ok=True)
    out_file = f"records/.{bench_name}_{name}_{repeat}_{rounds}.json"
    decompiler.export_records_json(out_file)
    print(f"Saved to {out_file}")

    decompile_path = os.path.join(bench_dir, ".decompile")
    if os.path.exists(decompile_path):
        shutil.rmtree(decompile_path)

    os.makedirs(decompile_path, exist_ok=True)
    decompiler.dump_best_to_decompile(decompile_path)
    print(
        f"Saved to {decompile_path}, "
        f"run python eval.py under {bench_dir} for evaluation."
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-n", "--name", type=str, default="llm4dec-6.7b-v1.5")
    parser.add_argument("-b", "--bench", type=str, default="exebench_real")
    parser.add_argument("-rt", "--repeat", type=int, default=1)
    parser.add_argument("-rd", "--round", type=int, default=1)

    args = parser.parse_args()
    print(args)

    dec(f"../../benchmarks/{args.bench}", args.name, args.repeat, args.round)