#!/usr/bin/env python3
import os
import re
import json
import shlex
import shutil
import logging
import warnings
import argparse
import tempfile
from tqdm import tqdm
from concurrent.futures import ProcessPoolExecutor

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from pdec.disassembler import DisAssembler
from pdec.decompiler import Decompiler
from pdec.configs import Config


ND_MODEL_NAME = "pdec-nd"
NR_MODEL_NAME = "pdec-nr"


def get_default_config():
    default_cc = os.environ.get("DEFAULT_CC", "gcc-12")
    default_cc_flag = os.environ.get("DEFAULT_CC_FLAG", "-O3")
    default_cc_flags = shlex.split(default_cc_flag)

    config = Config(
        compiler=default_cc,
        flags=default_cc_flags,
    )

    return config, default_cc, default_cc_flag, default_cc_flags


def _disasm_one(bin_path: str):
    disasm = DisAssembler()
    try:
        asm = disasm.apply(bin_path)
        return bin_path, asm, None
    except Exception as e:
        return bin_path, None, repr(e)


def parallel_disassemble(bin_paths, num_workers=None, chunksize=1):
    results = {}
    errors = {}

    with ProcessPoolExecutor(max_workers=num_workers) as ex:
        for bin_path, asm, err in tqdm(
            ex.map(_disasm_one, bin_paths, chunksize=chunksize),
            total=len(bin_paths),
            desc="Disassembling",
        ):
            if err is not None:
                errors[bin_path] = err
            results[bin_path] = asm

    asms = [results[p] for p in bin_paths]

    if errors:
        print(f"[WARN] {len(errors)} disassembly failures:")
        for path, err in errors.items():
            print(f"  - {path}: {err}")

    return asms


def collect_tasks(
    bench_name,
    benchmarks_root="../../benchmarks",
    num_workers=None,
    disasm_chunksize=1,
):
    bench_dir = os.path.join(benchmarks_root, bench_name)
    bin_dir = os.path.join(bench_dir, ".binary")

    if not os.path.isdir(bench_dir):
        raise FileNotFoundError(f"Benchmark directory not found: {bench_dir}")

    if not os.path.isdir(bin_dir):
        raise FileNotFoundError(f"Binary directory not found: {bin_dir}")

    bin_fnames = [x for x in os.listdir(bin_dir) if x.endswith(".o")]
    bin_fnames.sort()

    if not bin_fnames:
        raise RuntimeError(f"No .o files found under: {bin_dir}")

    task_names = [x.replace(".o", "") for x in bin_fnames]
    bin_paths = [os.path.join(bin_dir, x) for x in bin_fnames]

    print(f"[{bench_name}] Disassembling {len(bin_paths)} binaries ...")
    asms = parallel_disassemble(
        bin_paths,
        num_workers=num_workers,
        chunksize=disasm_chunksize,
    )

    return bench_dir, task_names, asms


def find_repair_record(
    bench_name,
    records_dir="records",
    init_repeat=None,
    init_rounds=None,
    repair_repeat=None,
    repair_rounds=None,
):
    if not os.path.isdir(records_dir):
        raise FileNotFoundError(f"Records directory not found: {records_dir}")

    if (
        init_repeat is not None
        and init_rounds is not None
        and repair_repeat is not None
        and repair_rounds is not None
    ):
        exact_name = (
            f"{bench_name}_{ND_MODEL_NAME}_{init_repeat}_{init_rounds}"
            f"_{NR_MODEL_NAME}_{repair_repeat}_{repair_rounds}_repair.json"
        )
        exact_path = os.path.join(records_dir, exact_name)

        if os.path.exists(exact_path):
            return exact_path

        raise FileNotFoundError(f"Exact repair record not found: {exact_path}")

    pattern = re.compile(rf"^{re.escape(bench_name)}_.*_repair\.json$")

    candidates = [
        os.path.join(records_dir, fname)
        for fname in os.listdir(records_dir)
        if pattern.match(fname)
    ]

    if not candidates:
        raise FileNotFoundError(
            f"No repair record found for benchmark '{bench_name}' under {records_dir}/"
        )

    candidates.sort(key=lambda p: os.path.getmtime(p), reverse=True)

    if len(candidates) > 1:
        print(f"[WARN] Multiple repair records found for {bench_name}.")
        print(f"       Using latest modified one: {candidates[0]}")
        print("       Other candidates:")
        for p in candidates[1:]:
            print(f"         - {p}")

    return candidates[0]


def truncate_one_record(record, topk):
    """
    Truncate one task record in original list order.

    Expected record shape:
        {
            "preds": [...],
            "dists": [...],
            ...
        }

    We directly keep preds[:K] and dists[:K].
    For safety, any other list field whose length equals the old preds length
    is also truncated to keep candidate-aligned fields consistent.
    """
    if not isinstance(record, dict):
        return 0, 0

    if "preds" not in record or not isinstance(record["preds"], list):
        return 0, 0

    old_len = len(record["preds"])

    if old_len <= topk:
        return 0, 0

    removed = old_len - topk

    for key, value in list(record.items()):
        if isinstance(value, list) and len(value) == old_len:
            record[key] = value[:topk]

    return 1, removed


def truncate_records_obj(obj, topk):
    """
    Traverse the JSON object and truncate dicts that directly contain a preds list.

    This does NOT sort anything.
    It only keeps the original-order first K elements of preds/dists/etc.
    """
    truncated_records = 0
    removed_preds = 0

    def visit(x):
        nonlocal truncated_records, removed_preds

        if isinstance(x, dict):
            if "preds" in x and isinstance(x["preds"], list):
                n_truncated, n_removed = truncate_one_record(x, topk)
                truncated_records += n_truncated
                removed_preds += n_removed
                return

            for value in x.values():
                visit(value)

        elif isinstance(x, list):
            for item in x:
                visit(item)

    visit(obj)
    return truncated_records, removed_preds


def make_topk_record_file(record_path, preds_topk):
    if preds_topk is None:
        return record_path, None

    if preds_topk <= 0:
        raise ValueError(f"--preds-topk must be positive, got {preds_topk}")

    with open(record_path, "r", encoding="utf-8") as f:
        obj = json.load(f)

    truncated_records, removed_preds = truncate_records_obj(obj, preds_topk)

    tmp = tempfile.NamedTemporaryFile(
        mode="w",
        suffix=".json",
        prefix="pdec_topk_record_",
        delete=False,
        encoding="utf-8",
    )

    with tmp:
        json.dump(obj, tmp, ensure_ascii=False, indent=2)

    print(
        f"[record] Kept original-order first {preds_topk} preds per record. "
        f"Truncated {truncated_records} records, removed {removed_preds} preds."
    )
    print(f"[record] Temporary top-k record: {tmp.name}")

    return tmp.name, tmp.name


def load_record_and_dump(
    bench_name,
    record_path,
    benchmarks_root="../../benchmarks",
    jobs=None,
    disasm_chunksize=1,
    unknown_configs=False,
    preds_topk=None,
):
    bench_dir, task_names, asms = collect_tasks(
        bench_name,
        benchmarks_root=benchmarks_root,
        num_workers=jobs,
        disasm_chunksize=disasm_chunksize,
    )

    decompile_path = os.path.join(bench_dir, ".decompile")

    if unknown_configs:
        config = None
    else:
        config, default_cc, default_cc_flag, default_cc_flags = get_default_config()
        print(f"[{bench_name}] [config] DEFAULT_CC      = {default_cc}")
        print(f"[{bench_name}] [config] DEFAULT_CC_FLAG = {default_cc_flag}")
        print(f"[{bench_name}] [config] parsed flags    = {default_cc_flags}")

    decompiler = Decompiler(
        server=None,
        model_name=NR_MODEL_NAME,
        n_gpus=1,
    )

    if unknown_configs:
        decompiler.set_tasks(task_names, asms)
    else:
        decompiler.set_tasks(task_names, asms, config=config)

    tmp_record_path = None

    try:
        load_path, tmp_record_path = make_topk_record_file(
            record_path,
            preds_topk=preds_topk,
        )

        print(f"[{bench_name}] Loading record: {load_path}")
        decompiler.load_records_json(load_path)

        if os.path.exists(decompile_path):
            shutil.rmtree(decompile_path)
        os.makedirs(decompile_path, exist_ok=True)

        print(f"[{bench_name}] Dumping best candidates to: {decompile_path}")
        decompiler.dump_best_to_decompile(decompile_path)

        print(f"[{bench_name}] Done.")

    finally:
        if tmp_record_path is not None and os.path.exists(tmp_record_path):
            os.remove(tmp_record_path)


def main():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "-b",
        "--bench",
        nargs="+",
        default=["human_eval", "synthesis", "exebench_real"],
        help="Benchmarks to process. Default: human_eval synthesis exebench",
    )
    parser.add_argument(
        "--benchmarks-root",
        type=str,
        default="../../benchmarks",
        help="Root directory containing benchmark folders.",
    )
    parser.add_argument(
        "--records-dir",
        type=str,
        default="records",
        help="Directory containing *_repair.json files.",
    )

    parser.add_argument("--init-repeat", type=int, default=10)
    parser.add_argument("--init-rounds", type=int, default=10)
    parser.add_argument("--repair-repeat", type=int, default=2)
    parser.add_argument("--repair-rounds", type=int, default=10)

    parser.add_argument(
        "--preds-topk",
        type=int,
        default=100,
        help=(
            "Keep only the original-order first K preds per record. "
            "dists and other candidate-aligned list fields are truncated together. "
            "If a record has fewer than K preds, all are kept."
        ),
    )

    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--disasm-chunksize", type=int, default=1)
    parser.add_argument("--unknown-configs", action="store_true")

    args = parser.parse_args()
    print(args)

    for bench_name in args.bench:
        print("=" * 80)
        print(f"Processing benchmark: {bench_name}")

        record_path = find_repair_record(
            bench_name=bench_name,
            records_dir=args.records_dir,
            init_repeat=args.init_repeat,
            init_rounds=args.init_rounds,
            repair_repeat=args.repair_repeat,
            repair_rounds=args.repair_rounds,
        )

        load_record_and_dump(
            bench_name=bench_name,
            record_path=record_path,
            benchmarks_root=args.benchmarks_root,
            jobs=args.jobs,
            disasm_chunksize=args.disasm_chunksize,
            unknown_configs=args.unknown_configs,
            preds_topk=args.preds_topk,
        )

    print("=" * 80)
    print("All done.")


if __name__ == "__main__":
    main()