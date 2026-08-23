#!/usr/bin/env python3
import argparse, csv, math, re, warnings
from collections import defaultdict
from pathlib import Path

import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Patch


def configure_paper_style():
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


def geometric_mean(values):
    vals = [float(v) for v in values if v is not None]

    if not vals:
        return None

    if any(v == 0 for v in vals):
        return 0.0

    return math.exp(
        sum(map(math.log, vals)) / len(vals)
    )


# ============================================================
# Blue sequential palette
# Light -> dark.
#
# Ours deliberately uses the darkest blue and a thicker border.
# Hatches are retained for grayscale / print readability.
# ============================================================

METHOD_STYLES = {
    "SLaDE": (
        "#deebf7",
        "++",
        1.0,
    ),

    "ForkLift": (
        "#c6dbef",
        "--",
        1.0,
    ),

    "LLM4Dec-v1.5": (
        "#9ecae1",
        "\\\\",
        1.0,
    ),

    "LLM4Dec-v2": (
        "#6baed6",
        "",
        1.0,
    ),

    "GPT-5.6-Ghidra": (
        "#4292c6",
        "///",
        1.0,
    ),

    "GPT-5.6": (
        "#2171b5",
        "..",
        1.0,
    ),

    "DeepSeek-R1": (
        "#08519c",
        "xx",
        1.0,
    ),

    "Ours": (
        "#08306b",
        "",
        1.8,
    ),
}


BENCHMARK_ALIASES = {
    "human_eval": "HumanEval",
    "humaneval": "HumanEval",
    "exebench": "Exebench",
    "exebench_real": "Exebench",
    "synthesis": "Synthesis",
}


METHOD_ALIASES = {
    "slade": "SLaDE",
    "forklift": "ForkLift",

    "ghidra": "GPT-5.6-Ghidra",
    "ghidra-refine": "GPT-5.6-Ghidra",
    "gpt-5.6-ghidra": "GPT-5.6-Ghidra",

    "llm4dec-6.7b-v1.5": "LLM4Dec-v1.5",
    "llm4dec-v1.5": "LLM4Dec-v1.5",
    "llm4decompile-v1.5": "LLM4Dec-v1.5",

    "llm4dec-6.7b-v2": "LLM4Dec-v2",
    "llm4dec-v2": "LLM4Dec-v2",
    "llm4decompile-v2": "LLM4Dec-v2",

    "gpt-5.4": "GPT-5.6",
    "gpt-5.6-luna": "GPT-5.6",
    "gpt-5.6": "GPT-5.6",

    "deepseek-r1": "DeepSeek-R1",

    "echo": "Ours",
    "echo-l": "Ours",
    "ours": "Ours",
}


DEFAULT_METRICS_CSVS = [
    Path(__file__).parent / "csv" / "metrics_slade_forklift.csv",
    Path(__file__).parent / "csv" / "metrics_ghidra.csv",
    Path(__file__).parent / "csv" / "metrics_gpt-5.6-luna.csv",
    Path(__file__).parent / "csv" / "metrics_llm4dec_6.7b.csv",
    Path(__file__).parent / "csv" / "metrics_ours.csv",
]


def normalize_benchmark(value):
    key = value.strip().lower().replace("-", "_")
    return BENCHMARK_ALIASES.get(
        key,
        value.strip(),
    )


def normalize_method(value):
    key = value.strip().lower()
    return METHOD_ALIASES.get(
        key,
        value.strip(),
    )


def normalize_config(value):
    match = re.search(
        r"\b(gcc|clang)(?:-[^\s]+)?\s+.*?-(O[0-3sz])\b",
        value,
        re.I,
    )

    if not match:
        raise ValueError(
            f"Unsupported compiler config: {value!r}"
        )

    return (
        f"{match.group(1).lower()}_"
        f"{match.group(2).upper()}"
    )


def percentage(value):
    number = float(value)

    if 0.0 <= number <= 1.0:
        return number * 100.0

    return number


def load_metrics(csv_paths):
    metrics = {}

    required = {
        "benchmark",
        "method",
        "config",
        "mr",
        "cr",
        "dist",
    }

    for csv_path in csv_paths:
        path = Path(csv_path)

        if not path.is_file():
            warnings.warn(
                f"Metrics CSV does not exist, skipping: {path}",
                stacklevel=2,
            )
            continue

        with path.open(
            newline="",
            encoding="utf-8",
        ) as stream:

            reader = csv.DictReader(stream)

            missing = (
                required
                - set(reader.fieldnames or [])
            )

            if missing:
                raise ValueError(
                    f"{path} is missing CSV columns: "
                    f"{sorted(missing)}"
                )

            for line_number, row in enumerate(
                reader,
                2,
            ):
                try:
                    key = (
                        normalize_benchmark(
                            row["benchmark"]
                        ),
                        normalize_method(
                            row["method"]
                        ),
                        normalize_config(
                            row["config"]
                        ),
                    )

                    metrics[key] = {
                        "mr": percentage(
                            row["mr"]
                        ),
                        "cr": percentage(
                            row["cr"]
                        ),
                        "dist": float(
                            row["dist"]
                        ),
                    }

                except (
                    TypeError,
                    ValueError,
                ) as exc:

                    raise ValueError(
                        f"Invalid metrics at "
                        f"{path}:{line_number}: "
                        f"{exc}"
                    ) from exc

    return metrics


def metric_rows(
    metrics,
    benchmarks,
    methods,
    config,
    metric_name,
):
    return [
        [
            metrics.get(
                (
                    benchmark,
                    method,
                    config,
                ),
                {},
            ).get(metric_name)

            for method in methods
        ]

        for benchmark in benchmarks
    ]


def add_geomean(
    benchmarks,
    rows,
):
    arr = np.array(
        rows,
        dtype=object,
    )

    gm = [
        geometric_mean(
            arr[:, i]
        )

        for i in range(
            arr.shape[1]
        )
    ]

    return (
        benchmarks + ["GeoMean"],
        rows + [gm],
    )


def plot_one(
    output_pdf,
    methods,
    benchmarks,
    rows,
    ylabel,
):
    benchmarks, rows = add_geomean(
        benchmarks,
        rows,
    )

    data = np.array(
        rows,
        dtype=object,
    )

    x = (
        np.arange(
            len(benchmarks)
        )
        * 1.18
    )

    total_width = 0.96
    bar_width = (
        total_width
        / len(methods)
    )

    fig, ax = plt.subplots(
        figsize=(11.4, 4.35)
    )

    for mi, method in enumerate(
        methods
    ):
        color, hatch, lw = (
            METHOD_STYLES.get(
                method,
                (
                    "#d9d9d9",
                    "",
                    1.0,
                ),
            )
        )

        offset = (
            mi
            - (len(methods) - 1) / 2
        ) * bar_width

        for bi in range(
            len(benchmarks)
        ):
            value = data[
                bi,
                mi,
            ]

            missing = (
                value is None
            )

            height = (
                0.8
                if missing
                else float(value)
            )

            bar = ax.bar(
                x[bi] + offset,
                height,
                width=bar_width * 0.92,

                color=(
                    "#ffffff"
                    if missing
                    else color
                ),

                edgecolor=(
                    "#8a8a8a"
                    if missing
                    else "#1f1f1f"
                ),

                hatch=(
                    "//"
                    if missing
                    else hatch
                ),

                linewidth=(
                    0.8
                    if missing
                    else lw
                ),
            )[0]

            if not missing:
                ax.text(
                    (
                        bar.get_x()
                        + bar.get_width() / 2
                    ),
                    height + 1.2,
                    f"{float(value):.0f}",

                    ha="center",
                    va="bottom",

                    fontsize=11,
                    fontweight="bold",

                    clip_on=False,
                )

    ax.set_ylabel(
        ylabel,
        fontweight="bold",
    )

    ax.set_xticks(
        x,
        benchmarks,
        fontweight="bold",
    )

    ax.set_ylim(
        0,
        118,
    )

    ax.set_yticks(
        np.arange(
            0,
            101,
            20,
        )
    )

    for tick in ax.get_yticklabels():
        tick.set_fontweight(
            "bold"
        )

    # Subtle horizontal grid, typical systems-paper style.
    ax.grid(
        axis="y",
        linestyle=":",
        linewidth=0.9,
        alpha=0.45,
    )

    ax.set_axisbelow(
        True
    )

    ax.spines[
        ["top", "right"]
    ].set_visible(
        False
    )

    ax.spines[
        ["left", "bottom"]
    ].set_linewidth(
        1.35
    )

    ax.set_xlim(
        x[0]
        - total_width * 0.62,

        x[-1]
        + total_width * 0.62,
    )

    handles = [
        Patch(
            facecolor=(
                METHOD_STYLES[m][0]
            ),

            edgecolor="#1f1f1f",

            hatch=(
                METHOD_STYLES[m][1]
            ),

            linewidth=(
                METHOD_STYLES[m][2]
            ),

            label=m,
        )

        for m in methods
    ]

    legend = ax.legend(
        handles=handles,

        loc="lower center",
        bbox_to_anchor=(
            0.5,
            1.01,
        ),

        ncol=len(methods),

        columnspacing=0.78,
        handlelength=1.05,
        handletextpad=0.32,
        borderaxespad=0.0,

        fontsize=14,
    )

    for text in legend.get_texts():
        text.set_fontweight(
            "bold"
        )

    fig.tight_layout()

    fig.savefig(
        output_pdf,
        bbox_inches="tight",
        pad_inches=0.025,
    )

    plt.close(fig)

    print(
        f"Saved figure to: "
        f"{output_pdf}"
    )


def print_ranges(
    metrics,
    methods,
):
    for metric, title in [
        (
            "mr",
            "Match Rate",
        ),
        (
            "cr",
            "Correctness Rate",
        ),
    ]:
        print(
            f"\n=== {title} ranges ==="
        )

        for method in methods:
            vals = [
                values[metric]

                for (
                    _,
                    m,
                    _,
                ), values
                in metrics.items()

                if (
                    m == method
                    and values.get(metric)
                    is not None
                )
            ]

            if vals:
                print(
                    f"{method:<18} "
                    f"{min(vals):.2f}-"
                    f"{max(vals):.2f}%"
                )


def print_improvements(
    metrics,
    metric,
    baselines,
):
    by_method = defaultdict(
        list
    )

    for (
        _,
        method,
        _,
    ), values in metrics.items():

        if values.get(metric) is not None:
            by_method[
                method
            ].append(
                values[metric]
            )

    ours = geometric_mean(
        by_method["Ours"]
    )

    baseline_geomeans = {
        method: geometric_mean(
            by_method[method]
        )

        for method in baselines

        if by_method.get(
            method
        )
    }

    best_method, best = max(
        baseline_geomeans.items(),
        key=lambda item: item[1],
    )

    abs_gain = (
        ours - best
    )

    rel_gain = (
        abs_gain
        / best
        * 100.0
    )

    multiples = {
        method: (
            ours / gm
        )

        for method, gm
        in baseline_geomeans.items()

        if gm > 0
    }

    avg_multiple = (
        geometric_mean(
            multiples.values()
        )
    )

    print(
        f"\n=== "
        f"{metric.upper()} "
        f"GeoMean / Improvement / Multiple "
        f"==="
    )

    print(
        f"Ours={ours:.2f}% | "
        f"Best={best_method} "
        f"{best:.2f}% | "
        f"Gain={abs_gain:+.2f} pp / "
        f"{rel_gain:+.2f}% | "
        f"Avg={avg_multiple:.2f}x"
    )

    print(
        "  "
        + " | ".join(
            f"{method}="
            f"{multiple:.2f}x"

            for method, multiple
            in multiples.items()
        )
    )


def print_summary(
    metrics,
):
    methods = [
        "SLaDE",
        "ForkLift",
        "LLM4Dec-v1.5",
        "LLM4Dec-v2",
        "GPT-5.6-Ghidra",
        "GPT-5.6",
        "DeepSeek-R1",
        "Ours",
    ]

    baselines = [
        method
        for method in methods
        if method != "Ours"
    ]

    print_ranges(
        metrics,
        methods,
    )

    print_improvements(
        metrics,
        "mr",
        baselines,
    )

    print_improvements(
        metrics,
        "cr",
        baselines,
    )


def parse_args():
    parser = argparse.ArgumentParser()

    parser.add_argument(
        "csv_paths",
        nargs="*",

        default=[
            str(path)
            for path
            in DEFAULT_METRICS_CSVS
        ],

        help=(
            "Metrics CSV files. "
            "Later rows/files override "
            "earlier entries."
        ),
    )

    parser.add_argument(
        "--output-dir",

        default=str(
            Path(__file__).parent
        ),

        help=(
            "Directory for generated "
            "PDF files."
        ),
    )

    return parser.parse_args()


def main():
    args = parse_args()

    configure_paper_style()

    metrics = load_metrics(
        args.csv_paths
    )

    output_dir = Path(
        args.output_dir
    )

    output_dir.mkdir(
        parents=True,
        exist_ok=True,
    )

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    common_methods = [
        "LLM4Dec-v1.5",
        "LLM4Dec-v2",
        "GPT-5.6-Ghidra",
        "GPT-5.6",
        "Ours",
    ]

    gcc_methods = [
        "SLaDE",
        *common_methods,
    ]

    clang_methods = [
        "ForkLift",
        *common_methods,
    ]

    match_configs = [
        (
            "all_baselines_mr_gcc_O1.pdf",
            gcc_methods,
            "gcc_O1",
        ),

        (
            "all_baselines_mr_gcc_O2.pdf",
            gcc_methods,
            "gcc_O2",
        ),

        (
            "all_baselines_mr_gcc_O3.pdf",
            gcc_methods,
            "gcc_O3",
        ),

        (
            "all_baselines_mr_clang_O3.pdf",
            clang_methods,
            "clang_O3",
        ),
    ]

    for (
        output,
        methods,
        config,
    ) in match_configs:

        plot_one(
            output_dir / output,
            methods,
            benchmarks,

            metric_rows(
                metrics,
                benchmarks,
                methods,
                config,
                "mr",
            ),

            "Match Rate (%)",
        )

    plot_one(
        output_dir
        / "all_baselines_cr_gcc_O3.pdf",

        gcc_methods,
        benchmarks,

        metric_rows(
            metrics,
            benchmarks,
            gcc_methods,
            "gcc_O3",
            "cr",
        ),

        "Correctness Rate (%)",
    )

    plot_one(
        output_dir
        / "all_baselines_cr_clang_O3.pdf",

        clang_methods,
        benchmarks,

        metric_rows(
            metrics,
            benchmarks,
            clang_methods,
            "clang_O3",
            "cr",
        ),

        "Correctness Rate (%)",
    )

    print_summary(
        metrics
    )


if __name__ == "__main__":
    main()
