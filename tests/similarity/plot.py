#!/usr/bin/env python3
import argparse, csv, json, math, re, subprocess
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import networkx as nx


SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parents[1]

FIELDS = [
    "benchmark", "method", "task", "available", "cfg_similarity",
    "cfg_ged", "cfg_ref_nodes", "cfg_ref_edges", "cfg_pred_nodes", "cfg_pred_edges",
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
            kind="entry" if kind == "ENTRY"
            else "exit" if kind == "EXIT"
            else "block",
        )

    for i, m in enumerate(blocks):
        end = blocks[i + 1].start() if i + 1 < len(blocks) else len(dump)
        chunk = dump[m.start():end]
        succ = re.search(r"(?m)^\s*Succs\s+\(\d+\):([^\n]*)", chunk)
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
        sim = 1.0 if denom == 0 else max(
            0.0, 1.0 - float(ged) / denom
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
    return evaluate(ref, pred if pred.is_file() else None, args)


def parse_args():
    p = argparse.ArgumentParser(
        description="Evaluate CFG similarity and plot a paper-style PDF."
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
    p.add_argument("--pdf", type=Path)
    p.add_argument("--clang", default="clang")
    p.add_argument("--timeout", type=int, default=3)
    p.add_argument("-j", "--jobs", type=int, default=32)

    p.add_argument(
        "--plot-only",
        action="store_true",
        help="Skip evaluation and plot an existing summary CSV.",
    )
    p.add_argument(
        "--summary-csv",
        type=Path,
        help=(
            "Summary CSV to load/save. Default: "
            "<results-root>/cfg_similarity_summary.csv"
        ),
    )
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

    work = [(ref, decompile, args) for ref in refs]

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
        w = csv.DictWriter(f, fieldnames=FIELDS)
        w.writeheader()
        w.writerows(rows)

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


def plot_summaries(summaries, output):
    try:
        import matplotlib.pyplot as plt
        import numpy as np
        from matplotlib.patches import Patch
    except ImportError as exc:
        raise RuntimeError(
            "Plotting requires matplotlib and numpy"
        ) from exc

    plt.rcParams.update({
        "font.size": 18,
        "font.weight": "bold",
        "axes.labelsize": 19,
        "axes.labelweight": "bold",
        "axes.titlesize": 19,
        "axes.titleweight": "bold",
        "legend.fontsize": 16,
        "xtick.labelsize": 17,
        "ytick.labelsize": 17,
        "figure.figsize": (11.4, 4.35),
        "figure.dpi": 120,
        "savefig.dpi": 300,
        "pdf.fonttype": 42,
        "ps.fonttype": 42,
        "axes.linewidth": 1.35,
        "legend.frameon": False,
    })

    method_aliases = {
        "slade": "SLaDE",
        "llm4dec-v1.5": "LLM4Dec-v1.5",
        "llm4dec-v2": "LLM4Dec-v2",
        "ghidra": "GPT-5.6-Ghidra",
        "gpt-5.6": "GPT-5.6",
        "pdec": "Ours",
        "pdec-l": "Ours",
        "ours": "Ours",
    }

    benchmark_aliases = {
        "human_eval": "HumanEval",
        "humaneval": "HumanEval",
        "exebench": "Exebench",
        "synthesis": "Synthesis",
    }

    styles = {
        "SLaDE": ("#fdd0a2", "++", 1.0),
        "LLM4Dec-v1.5": ("#9ecae1", "\\\\", 1.0),
        "LLM4Dec-v2": ("#6baed6", "", 1.0),
        "GPT-5.6-Ghidra": ("#ffffff", "///", 1.0),
        "GPT-5.6": ("#f2f2f2", "..", 1.0),
        "Ours": ("#08519c", "", 1.8),
    }

    methods = [
        "SLaDE",
        "LLM4Dec-v1.5",
        "LLM4Dec-v2",
        "GPT-5.6-Ghidra",
        "GPT-5.6",
        "Ours",
    ]

    base_benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    values = {}
    for row in summaries:
        benchmark = benchmark_aliases.get(
            row["benchmark"].lower(),
            row["benchmark"],
        )
        method = method_aliases.get(
            row["method"].lower(),
            row["method"],
        )
        values[(benchmark, method)] = (
            float(row["cfg_similarity"]) * 100.0
        )

    geomeans = {}
    for method in methods:
        vals = [
            values[(benchmark, method)]
            for benchmark in base_benchmarks
            if (benchmark, method) in values
        ]
        geomeans[method] = (
            math.exp(
                sum(math.log(v) for v in vals) / len(vals)
            )
            if vals and all(v > 0 for v in vals)
            else None
        )

    benchmarks = [*base_benchmarks, "GeoMean"]

    x = np.arange(len(benchmarks)) * 1.18
    total_width = 0.96
    bar_width = total_width / len(methods)

    fig, ax = plt.subplots(figsize=(11.4, 4.35))

    for mi, method in enumerate(methods):
        color, hatch, lw = styles[method]
        offset = (
            mi - (len(methods) - 1) / 2
        ) * bar_width

        for bi, benchmark in enumerate(benchmarks):
            value = (
                geomeans[method]
                if benchmark == "GeoMean"
                else values.get((benchmark, method))
            )

            missing = value is None
            height = 0.8 if missing else value

            bar = ax.bar(
                x[bi] + offset,
                height,
                width=bar_width * 0.92,
                color="#ffffff" if missing else color,
                edgecolor="#777777" if missing else "#000000",
                hatch="//" if missing else hatch,
                linewidth=0.8 if missing else lw,
            )[0]

            if not missing:
                ax.text(
                    bar.get_x() + bar.get_width() / 2,
                    height + 1.2,
                    f"{value:.0f}",
                    ha="center",
                    va="bottom",
                    fontsize=11,
                    fontweight="bold",
                    clip_on=False,
                )

    ax.set_ylabel("CFG Similarity (%)", fontweight="bold")
    ax.set_xticks(x, benchmarks, fontweight="bold")
    ax.set_ylim(0, 118)
    ax.set_yticks(np.arange(0, 101, 20))

    for tick in ax.get_yticklabels():
        tick.set_fontweight("bold")

    ax.grid(
        axis="y",
        linestyle=":",
        linewidth=1.0,
        alpha=0.65,
    )
    ax.set_axisbelow(True)
    ax.spines[["top", "right"]].set_visible(False)
    ax.spines[["left", "bottom"]].set_linewidth(1.35)
    ax.set_xlim(
        x[0] - total_width * 0.62,
        x[-1] + total_width * 0.62,
    )

    handles = [
        Patch(
            facecolor=styles[m][0],
            edgecolor="#000000",
            hatch=styles[m][1],
            linewidth=styles[m][2],
            label=m,
        )
        for m in methods
    ]

    legend = ax.legend(
        handles=handles,
        loc="lower center",
        bbox_to_anchor=(0.5, 1.01),
        ncol=len(methods),
        columnspacing=0.78,
        handlelength=1.05,
        handletextpad=0.32,
        borderaxespad=0.0,
        fontsize=14,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout()
    output.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(
        output,
        bbox_inches="tight",
        pad_inches=0.025,
    )
    plt.close(fig)

    print(f"Saved: {output}")


def main():
    args = parse_args()

    summary_csv = (
        args.summary_csv
        or args.results_root / "cfg_similarity_summary.csv"
    )
    pdf = (
        args.pdf
        or args.results_root / "cfg_similarity.pdf"
    )

    # Plot an existing summary without recomputing CFG/GED.
    if args.plot_only:
        summaries = load_summaries(summary_csv)
        print(f"Loaded: {summary_csv}")
        plot_summaries(summaries, pdf)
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

    summary_csv.parent.mkdir(
        parents=True,
        exist_ok=True,
    )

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
    plot_summaries(summaries, pdf)


if __name__ == "__main__":
    main()