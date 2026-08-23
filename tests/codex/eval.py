import argparse
import glob
import json
import os
from concurrent.futures import ProcessPoolExecutor

from echo.compiler import Compiler
from echo.configs import (
    Config,
    config_from_environment,
    infer_or_sample_config,
    prediction_configs,
)
from echo.utils import edit_dist, get_asm_inst_num
from tqdm import tqdm


def normalize_asm(asm):
    lines = asm.splitlines()
    if lines:
        lines[0] = "func0"
    return "\n".join(lines).rstrip("\n")


def get_default_config(code, config_text):
    if config_text:
        config = Config()
        config.from_str(config_text)
        return config

    try:
        return config_from_environment()[0]
    except KeyError:
        return infer_or_sample_config(code)


def evaluate_one(item):
    name, target_path, pred_path, config_text = item
    result = {
        "name": name,
        "dist": None,
        "match": False,
        "target_inst": None,
        "pred_inst": None,
        "error": None,
    }

    try:
        with open(target_path, encoding="utf-8") as f:
            target = normalize_asm(f.read())

        result["target_inst"] = get_asm_inst_num(target)

        with open(pred_path, encoding="utf-8") as f:
            code = f.read()

        default_config = get_default_config(code, config_text)
        compiler = Compiler()
        predictions = [
            compiler.apply(code, candidate)
            for candidate in prediction_configs(code, default_config)
        ]
        predictions = [candidate for candidate in predictions if candidate is not None]

        if not predictions:
            result["error"] = "prediction compilation failed"
            return result

        pred = min(predictions, key=lambda candidate: edit_dist(target, candidate))
        result["pred_inst"] = get_asm_inst_num(pred)
        result["dist"] = edit_dist(target, pred)
        result["match"] = result["dist"] == 0
    except Exception as exc:
        result["error"] = repr(exc)

    return result


def fmt_dist(value):
    return "-" if value is None else f"{value:.4f}"


def fmt_int(value):
    return "-" if value is None else str(value)


def print_results(results):
    rows = [
        [
            result["name"],
            "MATCH" if result["match"] else "MISS",
            fmt_dist(result["dist"]),
            fmt_int(result["target_inst"]),
            fmt_int(result["pred_inst"]),
            result["error"] or "",
        ]
        for result in results
    ]
    headers = ["name", "status", "dist", "target_inst", "pred_inst", "error"]
    widths = [
        max([len(headers[i]), *(len(row[i]) for row in rows)])
        for i in range(len(headers))
    ]

    def line(row):
        return (
            f"{row[0]:<{widths[0]}}  "
            f"{row[1]:<{widths[1]}}  "
            f"{row[2]:>{widths[2]}}  "
            f"{row[3]:>{widths[3]}}  "
            f"{row[4]:>{widths[4]}}  "
            f"{row[5]}"
        )

    print(line(headers))
    print("-" * len(line(headers)))
    for row in rows:
        print(line(row))


def main():
    parser = argparse.ArgumentParser(
        description="Evaluate reconstructed C files against target assembly."
    )
    parser.add_argument("--asm-dir", default="asm")
    parser.add_argument("--decompile-dir", default=".decompile")
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    args = parser.parse_args()

    target_paths = sorted(glob.glob(os.path.join(args.asm_dir, "*.s")))
    if args.limit:
        target_paths = target_paths[: args.limit]

    configs = {}
    configs_path = os.path.join(args.decompile_dir, ".configs.json")
    if os.path.isfile(configs_path):
        with open(configs_path, encoding="utf-8") as f:
            configs = json.load(f)

    work = []
    missing = []
    for target_path in target_paths:
        name = os.path.splitext(os.path.basename(target_path))[0]
        pred_paths = [os.path.join(args.decompile_dir, f"{name}.c")]
        pred_paths += sorted(
            glob.glob(os.path.join(args.decompile_dir, f"{name}.hyp*.c"))
        )
        pred_paths = [path for path in pred_paths if os.path.isfile(path)]

        if pred_paths:
            work.append((name, os.path.abspath(target_path), pred_paths[0], configs.get(name)))
        else:
            missing.append(name)

    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        results = list(
            tqdm(
                executor.map(evaluate_one, work),
                total=len(work),
                desc="Evaluating",
            )
        )

    results.sort(
        key=lambda result: (
            result["target_inst"] is None,
            result["target_inst"] if result["target_inst"] is not None else 0,
        )
    )
    total = len(target_paths)
    matches = sum(result["match"] for result in results)
    dists = [result["dist"] for result in results if result["dist"] is not None]
    failures = [result for result in results if result["error"]]
    target_insts = [
        result["target_inst"]
        for result in results
        if result["target_inst"] is not None
    ]
    pred_insts = [
        result["pred_inst"]
        for result in results
        if result["pred_inst"] is not None
    ]

    print("\n===== Summary =====")
    print(f"evaluated           : {len(results)}/{total}")
    print(f"match               : {matches}/{total} ({matches / total if total else 0:.4f})")
    print(f"avg dist            : {sum(dists) / len(dists) if dists else float('inf'):.4f}")
    print(f"missing predictions : {len(missing)}")
    print(f"failures            : {len(failures)}")
    if target_insts:
        print(f"avg target asm inst : {sum(target_insts) / len(target_insts):.2f}")
    if pred_insts:
        print(f"avg pred asm inst   : {sum(pred_insts) / len(pred_insts):.2f}")

    print("\n===== Per Case =====")
    print_results(results)
    if missing:
        print("\n===== Missing =====")
        print("\n".join(missing))


if __name__ == "__main__":
    main()
