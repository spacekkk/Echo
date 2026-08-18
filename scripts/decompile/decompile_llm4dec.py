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
from urllib.parse import urlsplit

from pdec.disassembler import DisAssembler
from pdec.utils import sanitize_filename_component
from pdec.configs import config_from_environment, name2compiler
from pdec.decompiler import Decompiler


def normalize_server_address(address):
    address = address.strip().rstrip("/")
    if "://" not in address:
        address = f"http://{address}"
    parsed = urlsplit(address)
    if not parsed.hostname:
        raise ValueError(f"Invalid server address: {address!r}")
    if parsed.port is None:
        address = f"{address}:8000"
    return address


def llm4dec_disam(
    bin_path,
    compiler,
    compiler_flag,
    func_name="func0",
):
    opt_state = sanitize_filename_component(compiler_flag)

    input_file = bin_path.replace(".binary", ".source").replace(".o", ".c")
    if not os.path.exists(input_file):
        input_file = bin_path.replace(".binary", ".c").replace(".o", ".c")
    output_file = f"{os.path.splitext(input_file)[0]}_out"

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


def dec(bench_dir, name, server, repeat, rounds, temperature):
    bin_dir = os.path.join(bench_dir, ".binary")
    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]
    bench_name = bench_dir.split("/")[-1]

    config, default_cc, default_cc_flag, default_cc_flags = config_from_environment()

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
        pseudo_dir_name = (
            f".{sanitize_filename_component(default_cc)}_"
            f"{sanitize_filename_component(default_cc_flag)}_pseudo"
        )
        priors = []
        for path in bin_paths:
            prior_path = path.replace(".binary", pseudo_dir_name).replace(".o", ".c")
            with open(prior_path, "r") as f:
                priors.append(f.read())
        prompts = [before + a.strip() + after for a in priors] * repeat

    names = task_names * repeat

    disasm = DisAssembler()
    pdec_asms = [disasm.apply(x) for x in tqdm(bin_paths)]

    print("Querying model ...")

    server = normalize_server_address(server)
    print(f"Server:   {server}")
    decompiler = Decompiler(server=server, model_name=name, n_gpus=8)
    decompiler.set_tasks(task_names, pdec_asms, config)
    decompiler.apply_external(
        names,
        prompts,
        config,
        n_repeats=repeat,
        rounds=rounds,
        temperature=temperature,
    )

    os.makedirs("records", exist_ok=True)
    config_label = (
        f"{sanitize_filename_component(default_cc)}_"
        f"{sanitize_filename_component(default_cc_flag)}"
    )
    out_file = (
        f"records/.{bench_name}_{name}_{config_label}_"
        f"{repeat}_{rounds}.json"
    )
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
    parser.add_argument("-b", "--bench", type=str, default="exebench")
    parser.add_argument("-rt", "--repeat", type=int, default=1)
    parser.add_argument("-rd", "--round", type=int, default=1)
    parser.add_argument("-t", "--temperature", type=float, default=0.0)
    parser.add_argument(
        "-s", "--server", "--server-address",
        required=True,
        help=(
            "vLLM server URL or host/IP. Bare addresses use "
            "http://<address>:8000."
        ),
    )

    args = parser.parse_args()
    print(args)

    dec(
        f"../../benchmarks/{args.bench}",
        args.name,
        args.server,
        args.repeat,
        args.round,
        args.temperature,
    )
