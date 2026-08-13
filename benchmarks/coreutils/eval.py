import argparse
import glob
import os
from concurrent.futures import ProcessPoolExecutor

from pdec.compiler import Compiler
from pdec.configs import Config, infer_or_sample_config
from pdec.disassembler import DisAssembler
from pdec.utils import edit_dist
from tqdm import tqdm


def load_manifest(path="functions.tsv"):
    tasks = {}
    with open(path, encoding="utf-8") as stream:
        for raw_line in stream:
            line = raw_line.rstrip("\n")
            if not line or line.startswith("#"):
                continue
            task_name, binary_rel, func_name, entry, ranges_text = line.split("\t")
            ranges = []
            for item in ranges_text.split(","):
                start, end = item.split("-", 1)
                ranges.append((int(start, 0), int(end, 0)))
            tasks[task_name] = {
                "binary": os.path.abspath(binary_rel),
                "func_name": func_name,
                "entry": int(entry, 0),
                "ranges": ranges,
            }
    return tasks


def normalize_target(asm):
    lines = asm.splitlines()
    if lines:
        lines[0] = "func0"
    return "\n".join(lines).rstrip("\n")


def evaluate_one(item):
    task_name, info, pred_path, config_text = item
    try:
        target = DisAssembler(
            data_info=True,
            func_name=info["func_name"],
            func_entry=info["entry"],
            func_ranges=info["ranges"],
            infer_bound=True,
        ).apply(info["binary"])
        if target is None:
            return task_name, None, False, "target disassembly failed"
        target = normalize_target(target)

        with open(pred_path, encoding="utf-8") as stream:
            code = stream.read()
        if config_text:
            config = Config()
            config.from_str(config_text)
        else:
            config = infer_or_sample_config(code)
        pred_asm = Compiler().apply(code, config)
        if pred_asm is None:
            return task_name, None, False, "prediction compilation failed"
        dist = edit_dist(target, pred_asm)
        return task_name, dist, dist == 0, None
    except Exception as exc:
        return task_name, None, False, repr(exc)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--decompile-dir", default=".decompile")
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    args = parser.parse_args()

    manifest = load_manifest()
    configs_path = os.path.join(args.decompile_dir, ".configs.json")
    configs = {}
    if os.path.isfile(configs_path):
        import json
        with open(configs_path, encoding="utf-8") as stream:
            configs = json.load(stream)
    names = list(manifest)
    if args.limit:
        names = names[:args.limit]
    work = []
    missing = []
    for name in names:
        paths = [os.path.join(args.decompile_dir, f"{name}.c")]
        paths += sorted(glob.glob(os.path.join(args.decompile_dir, f"{name}.hyp*.c")))
        paths = [path for path in paths if os.path.isfile(path)]
        if paths:
            work.append((name, manifest[name], paths[0], configs.get(name)))
        else:
            missing.append(name)

    results = []
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        for result in tqdm(executor.map(evaluate_one, work), total=len(work), desc="Evaluating"):
            results.append(result)

    matches = sum(match for _, _, match, _ in results)
    dists = [dist for _, dist, _, _ in results if dist is not None]
    failures = [(name, err) for name, _, _, err in results if err]
    total = len(names)
    print(f"evaluated: {len(results)}/{total}")
    print(f"match: {matches}/{total} ({matches / total if total else 0:.4f})")
    print(f"avg dist: {sum(dists) / len(dists) if dists else float('inf'):.6f}")
    print(f"missing predictions: {len(missing)}")
    print(f"failures: {len(failures)}")
    for name, dist, match, err in results:
        print(f"{name}\t{'MATCH' if match else 'MISS'}\t{dist}\t{err or ''}")


if __name__ == "__main__":
    main()
