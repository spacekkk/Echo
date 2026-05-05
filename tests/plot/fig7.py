#!/usr/bin/env python3
import math
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Patch


def configure_paper_style():
    plt.rcParams.update(
        {
            "font.size": 12,
            "font.weight": "bold",
            "axes.labelsize": 13,
            "axes.labelweight": "bold",
            "axes.titlesize": 13,
            "axes.titleweight": "bold",
            "legend.fontsize": 9,
            "xtick.labelsize": 11,
            "ytick.labelsize": 11,
            "figure.figsize": (10.8, 3.5),
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 1.0,
            "legend.frameon": False,
        }
    )


def geometric_mean(values):
    vals = [float(v) for v in values if v is not None and float(v) > 0]
    if not vals:
        return None
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


METHOD_STYLES = {
    "Ghidra": {
        "color": "#ffffff",
        "edgecolor": "#000000",
        "hatch": "///",
        "linewidth": 0.75,
    },
    "GPT-5.4": {
        "color": "#f2f2f2",
        "edgecolor": "#000000",
        "hatch": "..",
        "linewidth": 0.75,
    },
    "Claude Opus 4.6": {
        "color": "#e6e6e6",
        "edgecolor": "#000000",
        "hatch": "xx",
        "linewidth": 0.75,
    },
    "DeepSeek-R1": {
        "color": "#c6dbef",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 0.75,
    },
    "LLM4Decompile-v1.5": {
        "color": "#9ecae1",
        "edgecolor": "#000000",
        "hatch": "\\\\",
        "linewidth": 0.75,
    },
    "LLM4Decompile-v2": {
        "color": "#6baed6",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 0.75,
    },
    "SLaDe": {
        "color": "#fdd0a2",
        "edgecolor": "#000000",
        "hatch": "++",
        "linewidth": 0.75,
    },
    "ForkLift": {
        "color": "#fdae6b",
        "edgecolor": "#000000",
        "hatch": "--",
        "linewidth": 0.75,
    },
    "Ours": {
        "color": "#08519c",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 1.35,
    },
}


MISSING_STYLE = {
    "color": "#ffffff",
    "edgecolor": "#777777",
    "hatch": "//",
    "linewidth": 0.55,
}


def add_geomean_column(benchmarks, data_rows):
    new_benchmarks = list(benchmarks) + ["GeoMean"]
    new_rows = []

    arr = np.array(data_rows, dtype=object)
    num_methods = arr.shape[1]

    geomean_row = []
    for method_idx in range(num_methods):
        col = [arr[row_idx, method_idx] for row_idx in range(arr.shape[0])]
        geomean_row.append(geometric_mean(col))

    for row in data_rows:
        new_rows.append(list(row))
    new_rows.append(geomean_row)

    return new_benchmarks, new_rows


def plot_one_config(output_pdf, methods, benchmarks, data_rows):
    benchmarks, data_rows = add_geomean_column(benchmarks, data_rows)
    data = np.array(data_rows, dtype=object)

    num_benchmarks = len(benchmarks)
    num_methods = len(methods)

    group_spacing = 1.35
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.88
    bar_width = total_width / num_methods
    placeholder_height = 0.8

    fig, ax = plt.subplots(figsize=(10.8, 3.5))

    for method_idx, method in enumerate(methods):
        offset = (method_idx - (num_methods - 1) / 2) * bar_width
        style = METHOD_STYLES.get(
            method,
            {
                "color": "#dddddd",
                "edgecolor": "#000000",
                "hatch": "",
                "linewidth": 0.75,
            },
        )

        for bench_idx, _ in enumerate(benchmarks):
            value = data[bench_idx, method_idx]
            is_missing = value is None

            height = placeholder_height if is_missing else float(value)
            bar_style = MISSING_STYLE if is_missing else style

            bars = ax.bar(
                x[bench_idx] + offset,
                height,
                width=bar_width * 0.92,
                color=bar_style["color"],
                edgecolor=bar_style["edgecolor"],
                hatch=bar_style["hatch"],
                linewidth=bar_style["linewidth"],
            )

            if not is_missing:
                for bar in bars:
                    ax.text(
                    bar.get_x() + bar.get_width() / 2,
                    bar.get_height() + 1.0,
                    f"{float(value):.1f}",
                    ha="center",
                    va="bottom",
                    fontsize=6.6,
                    fontweight="bold",
                    rotation=0,
                    clip_on=False,
                )
                    

    ax.set_ylabel("Correctness Rate (%)", fontweight="bold")

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    ax.set_ylim(0, 112)
    ax.set_yticks(np.arange(0, 101, 20))

    for tick in ax.get_yticklabels():
        tick.set_fontweight("bold")

    ax.grid(
        True,
        axis="y",
        linestyle=":",
        linewidth=0.75,
        alpha=0.65,
    )
    ax.set_axisbelow(True)

    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.spines["left"].set_linewidth(1.0)
    ax.spines["bottom"].set_linewidth(1.0)

    left_margin = total_width * 0.75
    right_margin = total_width * 0.75
    ax.set_xlim(x[0] - left_margin, x[-1] + right_margin)

    legend_handles = []
    for method in methods:
        style = METHOD_STYLES.get(
            method,
            {
                "color": "#dddddd",
                "edgecolor": "#000000",
                "hatch": "",
                "linewidth": 0.75,
            },
        )
        legend_handles.append(
            Patch(
                facecolor=style["color"],
                edgecolor=style["edgecolor"],
                hatch=style["hatch"],
                linewidth=style["linewidth"],
                label=method,
            )
        )

    legend = ax.legend(
        handles=legend_handles,
        loc="lower center",
        bbox_to_anchor=(0.5, 1.01),
        ncol=min(8, len(methods)),
        columnspacing=1.15,
        handlelength=1.05,
        handletextpad=0.35,
        borderaxespad=0.0,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout()
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)

    print(f"Saved figure to: {output_pdf}")


def main():
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    configs = [
        {
            "output_pdf": "fig7_gcc_O1.pdf",
            "methods": [
                "Ghidra",
                "GPT-5.4",
                "Claude Opus 4.6",
                "DeepSeek-R1",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "Ours",
            ],
            "data": [
                [13.4, None, None, 63.4, 35.4, 53.1, 90.2],
                [6.5, None, None, 15.0, 22.5, 15.5, 91.5],
                [59.8, None, None, 92.9, 73.2, 78.6, 98.2],
            ],
        },
        {
            "output_pdf": "fig7_gcc_O2.pdf",
            "methods": [
                "Ghidra",
                "GPT-5.4",
                "Claude Opus 4.6",
                "DeepSeek-R1",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "Ours",
            ],
            "data": [
                [9.8, None, None, 59.2, 35.4, 42.7, 84.2],
                [6.5, None, None, 13.0, 22.0, 15.5, 90.5],
                [55.4, None, None, 91.1, 72.3, 82.1, 95.5],
            ],
        },
        {
            "output_pdf": "fig7_gcc_O3.pdf",
            "methods": [
                "Ghidra",
                "GPT-5.4",
                "Claude Opus 4.6",
                "DeepSeek-R1",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "SLaDe",
                "Ours",
            ],
            "data": [
                [6.7, None, None, 62.2, 31.1, 37.8, 8.5, 83.5],
                [2.0, None, None, 13.0, 22.5, 16.0, 58.5, 90.0],
                [20.5, None, None, 83.9, 71.4, 72.3, 42.9, 96.0],
            ],
        },
        {
            "output_pdf": "fig7_clang_O3.pdf",
            "methods": [
                "Ghidra",
                "GPT-5.4",
                "Claude Opus 4.6",
                "DeepSeek-R1",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "ForkLift",
                "Ours",
            ],
            "data": [
                [4.8, None, None, 57.3, 34.8, 40.0, 7.9, 81.1],
                [4.5, None, None, 14.0, 24.5, 13.0, 68.0, 90.0],
                [6.3, None, None, 80.4, 73.2, 58.9, 45.5, 98.2],
            ],
        },
    ]

    for cfg in configs:
        plot_one_config(
            output_pdf=cfg["output_pdf"],
            methods=cfg["methods"],
            benchmarks=benchmarks,
            data_rows=cfg["data"],
        )


if __name__ == "__main__":
    main()