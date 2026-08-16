import argparse
import glob
import json
import os
from concurrent.futures import ProcessPoolExecutor

from pdec.compiler import Compiler
from pdec.configs import (
    Config,
    config_from_environment,
    infer_or_sample_config,
    prediction_configs,
)
from pdec.disassembler import DisAssembler
from pdec.utils import edit_dist, get_asm_inst_num
from tqdm import tqdm


def load_manifest(path="functions.tsv"):
    tasks = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line or line.startswith("#"):
                continue
            name, binary, func, entry, ranges_text = line.split("\t")
            ranges = [tuple(int(x, 0) for x in r.split("-", 1)) for r in ranges_text.split(",")]
            tasks[name] = {
                "binary": os.path.abspath(binary),
                "func_name": func,
                "entry": int(entry, 0),
                "ranges": ranges,
            }
    return tasks


def normalize_target(asm):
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
    name, info, pred_path, config_text = item
    result = {
        "name": name,
        "dist": None,
        "match": False,
        "target_inst": None,
        "pred_inst": None,
        "error": None,
    }

    try:
        target = DisAssembler(
            data_info=True,
            func_name=info["func_name"],
            func_entry=info["entry"],
            func_ranges=info["ranges"],
            infer_bound=True,
        ).apply(info["binary"])

        if target is None:
            result["error"] = "target disassembly failed"
            return result

        target = normalize_target(target)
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
        return result

    except Exception as e:
        result["error"] = repr(e)
        return result


def fmt_dist(x):
    return "-" if x is None else f"{x:.4f}"


def fmt_int(x):
    return "-" if x is None else str(x)


def print_results(results):
    rows = [
        [
            r["name"],
            "MATCH" if r["match"] else "MISS",
            fmt_dist(r["dist"]),
            fmt_int(r["target_inst"]),
            fmt_int(r["pred_inst"]),
            r["error"] or "",
        ]
        for r in results
    ]

    headers = ["name", "status", "dist", "target_inst", "pred_inst", "error"]
    widths = [
        max(len(headers[i]), *(len(row[i]) for row in rows))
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
    parser = argparse.ArgumentParser()
    parser.add_argument("--manifest", default="functions.tsv")
    parser.add_argument("--decompile-dir", default=".decompile")
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    args = parser.parse_args()

    manifest = load_manifest(args.manifest)

    configs = {}
    configs_path = os.path.join(args.decompile_dir, ".configs.json")
    if os.path.isfile(configs_path):
        with open(configs_path, encoding="utf-8") as f:
            configs = json.load(f)

    names = list(manifest)
    if args.limit:
        names = names[:args.limit]

    work, missing = [], []
    for name in names:
        paths = [os.path.join(args.decompile_dir, f"{name}.c")]
        paths += sorted(glob.glob(os.path.join(args.decompile_dir, f"{name}.hyp*.c")))
        paths = [p for p in paths if os.path.isfile(p)]

        if paths:
            work.append((name, manifest[name], paths[0], configs.get(name)))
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

    # target instruction count ascending; None goes last
    results.sort(key=lambda r: (
        r["target_inst"] is None,
        r["target_inst"] if r["target_inst"] is not None else 0,
    ))

    total = len(names)
    matches = sum(r["match"] for r in results)
    dists = [r["dist"] for r in results if r["dist"] is not None]
    failures = [r for r in results if r["error"]]
    target_insts = [r["target_inst"] for r in results if r["target_inst"] is not None]
    pred_insts = [r["pred_inst"] for r in results if r["pred_inst"] is not None]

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
