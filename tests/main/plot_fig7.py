#!/usr/bin/env python3
import math
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Patch


def configure_paper_style():
    plt.rcParams.update(
        {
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
        "linewidth": 1.0,
    },
    "SLaDe": {
        "color": "#fdd0a2",
        "edgecolor": "#000000",
        "hatch": "++",
        "linewidth": 1.0,
    },
    "ForkLift": {
        "color": "#fdae6b",
        "edgecolor": "#000000",
        "hatch": "--",
        "linewidth": 1.0,
    },
    "LLM4Decompile-v1.5": {
        "color": "#9ecae1",
        "edgecolor": "#000000",
        "hatch": "\\\\",
        "linewidth": 1.0,
    },
    "LLM4Decompile-v2": {
        "color": "#6baed6",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 1.0,
    },
    "GPT-5.4": {
        "color": "#f2f2f2",
        "edgecolor": "#000000",
        "hatch": "..",
        "linewidth": 1.0,
    },
    "DeepSeek-R1": {
        "color": "#c6dbef",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 1.0,
    },
    "Ours": {
        "color": "#08519c",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 1.8,
    },
}


MISSING_STYLE = {
    "color": "#ffffff",
    "edgecolor": "#777777",
    "hatch": "//",
    "linewidth": 0.8,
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

    group_spacing = 1.18
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.96
    bar_width = total_width / num_methods
    placeholder_height = 0.8

    fig, ax = plt.subplots(figsize=(11.4, 4.35))

    for method_idx, method in enumerate(methods):
        offset = (method_idx - (num_methods - 1) / 2) * bar_width
        style = METHOD_STYLES.get(
            method,
            {
                "color": "#dddddd",
                "edgecolor": "#000000",
                "hatch": "",
                "linewidth": 1.0,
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
                        bar.get_height() + 1.2,
                        f"{float(value):.0f}",
                        ha="center",
                        va="bottom",
                        fontsize=12,
                        fontweight="bold",
                        rotation=0,
                        clip_on=False,
                    )

    ax.set_ylabel("Equivalence Rate (%)", fontweight="bold")

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    ax.set_ylim(0, 118)
    ax.set_yticks(np.arange(0, 101, 20))

    for tick in ax.get_yticklabels():
        tick.set_fontweight("bold")

    ax.grid(
        True,
        axis="y",
        linestyle=":",
        linewidth=1.0,
        alpha=0.65,
    )
    ax.set_axisbelow(True)

    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.spines["left"].set_linewidth(1.35)
    ax.spines["bottom"].set_linewidth(1.35)

    left_margin = total_width * 0.62
    right_margin = total_width * 0.62
    ax.set_xlim(x[0] - left_margin, x[-1] + right_margin)

    legend_handles = []
    for method in methods:
        style = METHOD_STYLES.get(
            method,
            {
                "color": "#dddddd",
                "edgecolor": "#000000",
                "hatch": "",
                "linewidth": 1.0,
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
        ncol=min(4, len(methods)),
        columnspacing=0.78,
        handlelength=1.05,
        handletextpad=0.32,
        borderaxespad=0.0,
        fontsize=14,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout()
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.025)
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
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "GPT-5.4",
                "DeepSeek-R1",
                "Ours",
            ],
            "data": [
                [13.4, 34.8, 53.1, 55.5, 63.4, 90.2],
                [27.0, 38.5, 42.5, 64.0, 69.5, 88.5],
                [59.8, 70.5, 78.6, 89.3, 92.9, 98.2],
            ],
        },
        {
            "output_pdf": "fig7_gcc_O2.pdf",
            "methods": [
                "Ghidra",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "GPT-5.4",
                "DeepSeek-R1",
                "Ours",
            ],
            "data": [
                [9.8, 37.8, 42.7, 61.0, 59.2, 84.2],
                [24.0, 35.5, 44.0, 60.5, 66.0, 85.5],
                [55.4, 79.5, 82.1, 90.2, 91.1, 95.5],
            ],
        },
        {
            "output_pdf": "fig7_gcc_O3.pdf",
            "methods": [
                "Ghidra",
                "SLaDe",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "GPT-5.4",
                "DeepSeek-R1",
                "Ours",
            ],
            "data": [
                [6.7, 8.5, 34.7, 47.0, 59.7, 62.2, 85.4],
                [23.5, 28, 37.5, 39.0, 58.0, 66.0, 82.5],
                [20.5, 42.9, 73.2, 75.9, 90.2, 83.9, 93.8],
            ],
        },
        {
            "output_pdf": "fig7_clang_O3.pdf",
            "methods": [
                "Ghidra",
                "ForkLift",
                "LLM4Decompile-v1.5",
                "LLM4Decompile-v2",
                "GPT-5.4",
                "DeepSeek-R1",
                "Ours",
            ],
            "data": [
                [4.8, 7.9, 25, 43.3, 47.0, 57.3, 81.1],
                [20.0, 46.5, 37, 39.5, 59.5, 65.0, 85.5],
                [6.3, 45.5, 54.5, 58.9, 81.3, 80.4, 98.2],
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