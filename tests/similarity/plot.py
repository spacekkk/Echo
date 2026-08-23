#!/usr/bin/env python3
import argparse, csv, json, re, subprocess
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import networkx as nx


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]

FIELDS = [
    "benchmark", "method", "task", "available", "cfg_similarity",
    "cfg_ged", "cfg_ref_nodes", "cfg_ref_edges",
    "cfg_pred_nodes", "cfg_pred_edges",
]

METHOD_ALIASES = {
    "slade": "SLaDE",
    "llm4dec-v1.5": "LLM4Dec-v1.5",
    "llm4dec-v2": "LLM4Dec-v2",
    "ghidra": "GPT-5.6-Ghidra",
    "gpt-5.6": "GPT-5.6",
    "echo": "Ours",
    "echo-l": "Ours",
    "ours": "Ours",
}

BENCHMARK_ALIASES = {
    "human_eval": "HumanEval",
    "humaneval": "HumanEval",
    "exebench": "Exebench",
    "synthesis": "Synthesis",
}

METHODS = [
    "SLaDE",
    "LLM4Dec-v1.5",
    "LLM4Dec-v2",
    "GPT-5.6-Ghidra",
    "GPT-5.6",
    "Ours",
]

BENCHMARKS = [
    "HumanEval",
    "Exebench",
    "Synthesis",
]


def run(cmd, timeout):
    return subprocess.run(
        cmd, text=True, capture_output=True, timeout=timeout, check=False
    )


def clang_cfg(path, clang, timeout):
    try:
        r = run([
            clang, "-fsyntax-only", "-Wno-everything",
            "-Xclang", "-analyze",
            "-Xclang", "-analyzer-checker=debug.DumpCFG",
            str(path),
        ], timeout)
    except Exception:
        return None

    dump = r.stderr + "\n" + r.stdout
    blocks = list(re.finditer(
        r"(?m)^\s*\[B(\d+)(?:\s+\((ENTRY|EXIT)\))?\]", dump
    ))
    if not blocks:
        return None

    g = nx.DiGraph()

    for m in blocks:
        bid, kind = int(m.group(1)), m.group(2)
        g.add_node(
            bid,
            kind=(
                "entry" if kind == "ENTRY"
                else "exit" if kind == "EXIT"
                else "block"
            ),
        )

    for i, m in enumerate(blocks):
        end = blocks[i + 1].start() if i + 1 < len(blocks) else len(dump)
        chunk = dump[m.start():end]

        succ = re.search(
            r"(?m)^\s*Succs\s+\(\d+\):([^\n]*)",
            chunk,
        )
        if not succ:
            continue

        src = int(m.group(1))
        for x in re.findall(r"\bB(\d+)\b", succ.group(1)):
            dst = int(x)
            if dst not in g:
                return None
            g.add_edge(src, dst)

    return g


def cfg_similarity(ref_path, pred_path, clang, timeout):
    rg = clang_cfg(ref_path, clang, timeout)
    pg = clang_cfg(pred_path, clang, timeout)

    if rg is None or pg is None:
        return 0.0, None, 0, 0, 0, 0

    rn, re_ = rg.number_of_nodes(), rg.number_of_edges()
    pn, pe = pg.number_of_nodes(), pg.number_of_edges()

    try:
        ged = nx.graph_edit_distance(
            rg,
            pg,
            node_subst_cost=lambda a, b: 0 if a["kind"] == b["kind"] else 1,
            node_del_cost=lambda _: 1,
            node_ins_cost=lambda _: 1,
            edge_subst_cost=lambda a, b: 0,
            edge_del_cost=lambda _: 1,
            edge_ins_cost=lambda _: 1,
            timeout=timeout,
        )
        if ged is None:
            raise RuntimeError

        denom = rn + re_ + pn + pe
        sim = (
            1.0 if denom == 0
            else max(0.0, 1.0 - float(ged) / denom)
        )

        return sim, float(ged), rn, re_, pn, pe

    except Exception:
        return 0.0, None, rn, re_, pn, pe


def evaluate(ref_path, pred_path, args):
    row = {k: "" for k in FIELDS}
    row.update({
        "benchmark": args.benchmark,
        "method": args.method,
        "task": ref_path.stem,
        "available": int(pred_path is not None),
        "cfg_similarity": 0.0,
        "cfg_ref_nodes": 0,
        "cfg_ref_edges": 0,
        "cfg_pred_nodes": 0,
        "cfg_pred_edges": 0,
    })

    if pred_path is None:
        return row

    sim, ged, rn, re_, pn, pe = cfg_similarity(
        ref_path, pred_path, args.clang, args.timeout
    )

    row.update({
        "cfg_similarity": sim,
        "cfg_ged": "" if ged is None else ged,
        "cfg_ref_nodes": rn,
        "cfg_ref_edges": re_,
        "cfg_pred_nodes": pn,
        "cfg_pred_edges": pe,
    })

    return row


def evaluate_task(item):
    ref, decompile, args = item
    pred = decompile / ref.name
    return evaluate(
        ref,
        pred if pred.is_file() else None,
        args,
    )


def parse_args():
    p = argparse.ArgumentParser(
        description="Evaluate CFG similarity and output a LaTeX table."
    )

    p.add_argument(
        "-m", "--method",
        action="append",
        help="Method to evaluate; repeatable.",
    )
    p.add_argument(
        "-b", "--benchmark",
        action="append",
        help="Benchmark to evaluate; repeatable.",
    )
    p.add_argument(
        "--results-root",
        type=Path,
        default=SCRIPT_DIR / "results",
    )
    p.add_argument("--reference-dir", type=Path)
    p.add_argument("--decompile-dir", type=Path)
    p.add_argument("--output", type=Path)

    p.add_argument(
        "--table",
        type=Path,
        help=(
            "LaTeX table output. Default: "
            "<results-root>/cfg_similarity_table.tex"
        ),
    )

    p.add_argument(
        "--summary-csv",
        type=Path,
        help=(
            "Summary CSV to load/save. Default: "
            "<results-root>/cfg_similarity_summary.csv"
        ),
    )

    p.add_argument(
        "--table-only",
        action="store_true",
        help="Skip evaluation and generate the table from an existing summary CSV.",
    )

    p.add_argument("--clang", default="clang")
    p.add_argument("--timeout", type=int, default=3)
    p.add_argument("-j", "--jobs", type=int, default=32)

    return p.parse_args()


def evaluate_one(args, method, benchmark):
    base = args.results_root / method / benchmark
    decompile = args.decompile_dir or base / ".decompile"
    reference = (
        args.reference_dir
        or REPO_ROOT / "benchmarks" / benchmark / ".source"
    )
    output = args.output or base / "cfg_similarity.csv"

    args.method = method
    args.benchmark = benchmark

    refs = sorted(reference.glob("*.c"))
    if not refs:
        raise RuntimeError(f"No reference files: {reference}")

    work = [
        (ref, decompile, args)
        for ref in refs
    ]

    if args.jobs == 1:
        row_iter = map(evaluate_task, work)
        executor = None
    else:
        executor = ProcessPoolExecutor(max_workers=args.jobs)
        row_iter = executor.map(evaluate_task, work)

    rows = []

    try:
        for i, row in enumerate(row_iter, 1):
            rows.append(row)
            print(
                f"[{i}/{len(refs)}] {row['task']}: "
                f"cfg={row['cfg_similarity']:.4f}"
            )
    finally:
        if executor is not None:
            executor.shutdown()

    output.parent.mkdir(parents=True, exist_ok=True)

    with output.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(rows)

    summary = {
        "benchmark": benchmark,
        "method": method,
        "tasks": len(rows),
        "coverage": (
            sum(r["available"] for r in rows) / len(rows)
            if rows else 0.0
        ),
        "cfg_similarity": (
            sum(float(r["cfg_similarity"]) for r in rows) / len(rows)
            if rows else 0.0
        ),
    }

    summary_path = output.with_suffix(".summary.json")
    summary_path.write_text(
        json.dumps(summary, indent=2) + "\n",
        encoding="utf-8",
    )

    print(json.dumps(summary, indent=2))
    print(f"Saved: {output}")
    print(f"Saved: {summary_path}")

    return summary


def load_summaries(path):
    if not path.is_file():
        raise FileNotFoundError(path)

    with path.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    for row in rows:
        row["tasks"] = int(row["tasks"])
        row["coverage"] = float(row["coverage"])
        row["cfg_similarity"] = float(row["cfg_similarity"])

    return rows


def latex_escape(text):
    return (
        text.replace("\\", r"\textbackslash{}")
        .replace("_", r"\_")
        .replace("&", r"\&")
        .replace("%", r"\%")
        .replace("#", r"\#")
    )


def write_latex_table(summaries, output):
    values = {}

    for row in summaries:
        method = METHOD_ALIASES.get(
            row["method"].lower(),
            row["method"],
        )
        benchmark = BENCHMARK_ALIASES.get(
            row["benchmark"].lower(),
            row["benchmark"],
        )

        values[(method, benchmark)] = (
            float(row["cfg_similarity"]) * 100.0
        )

    table_rows = []

    for method in METHODS:
        cells = [
            "--"
            if values.get((method, benchmark)) is None
            else f"{values[(method, benchmark)]:.1f}"
            for benchmark in BENCHMARKS
        ]

        table_rows.append(
            f"{latex_escape(method)} & "
            + " & ".join(cells)
            + r" \\"
        )

    text = "\n".join([
        r"\begin{table}[!tbp]",
        r"  \centering",
        r"  \caption{CFG similarity across different decompilation methods.}",
        r"  \label{tab:cfg_similarity}",
        r"  \begin{tabular}{lccc}",
        r"    \toprule",
        r"    Method & HumanEval & Exebench & Synthesis \\",
        r"    \midrule",
        *[f"    {row}" for row in table_rows],
        r"    \bottomrule",
        r"  \end{tabular}",
        r"\end{table}",
        "",
    ])

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(text, encoding="utf-8")

    print(f"Saved: {output}")
    print()
    print(text)


def main():
    args = parse_args()

    summary_csv = (
        args.summary_csv
        or args.results_root / "cfg_similarity_summary.csv"
    )

    table_path = (
        args.table
        or args.results_root / "cfg_similarity_table.tex"
    )

    # Only regenerate the LaTeX table from previous results.
    if args.table_only:
        summaries = load_summaries(summary_csv)
        print(f"Loaded: {summary_csv}")
        write_latex_table(summaries, table_path)
        return

    if (
        args.decompile_dir
        or args.reference_dir
        or args.output
    ) and not (
        args.method
        and len(args.method) == 1
        and args.benchmark
        and len(args.benchmark) == 1
    ):
        raise SystemExit(
            "--decompile-dir, --reference-dir, and --output "
            "require exactly one method and one benchmark"
        )

    if not args.results_root.is_dir():
        raise FileNotFoundError(args.results_root)

    methods = args.method or sorted(
        p.name
        for p in args.results_root.iterdir()
        if p.is_dir() and p.name != "logs"
    )

    jobs = []

    for method in methods:
        method_dir = args.results_root / method
        if not method_dir.is_dir():
            continue

        benchmarks = args.benchmark or sorted(
            p.name
            for p in method_dir.iterdir()
            if p.is_dir()
        )

        for benchmark in benchmarks:
            if (
                (method_dir / benchmark / ".decompile").is_dir()
                or args.decompile_dir
            ):
                jobs.append((method, benchmark))

    if not jobs:
        raise RuntimeError(
            f"No .decompile directories found under {args.results_root}"
        )

    summaries = [
        evaluate_one(args, method, benchmark)
        for method, benchmark in jobs
    ]

    summary_csv.parent.mkdir(parents=True, exist_ok=True)

    with summary_csv.open(
        "w",
        newline="",
        encoding="utf-8",
    ) as f:
        writer = csv.DictWriter(
            f,
            fieldnames=list(summaries[0]),
        )
        writer.writeheader()
        writer.writerows(summaries)

    print(f"Saved: {summary_csv}")

    write_latex_table(
        summaries,
        table_path,
    )


if __name__ == "__main__":
    main()