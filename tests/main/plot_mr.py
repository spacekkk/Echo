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
            "figure.figsize": (12.0, 4.45),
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


def add_geomean_column(benchmarks, data_rows):
    """
    Add a GeoMean benchmark column.

    data_rows shape:
        num_benchmarks x num_methods
    """
    new_benchmarks = list(benchmarks) + ["GeoMean"]

    arr = np.array(data_rows, dtype=object)
    num_methods = arr.shape[1]

    geomean_row = []
    for method_idx in range(num_methods):
        values = [arr[bench_idx, method_idx] for bench_idx in range(arr.shape[0])]
        geomean_row.append(geometric_mean(values))

    new_rows = [list(row) for row in data_rows]
    new_rows.append(geomean_row)

    return new_benchmarks, new_rows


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


def main():
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    methods = [
        "Ghidra",
        "SLaDe",
        "LLM4Decompile-v1.5",
        "LLM4Decompile-v2",
        "GPT-5.4",
        "DeepSeek-R1",
        "Ours",
    ]

    data_rows = [
        [3.1, 5.5, 12.2, 12.2, 9.2, 6.7, 74.0],
        [2.0, 26.5, 30.5, 30.5, 49.0, 48.5, 79.5],
        [0.8, 34.8, 42.0, 33.9, 29.0, 9.8, 91.0],
    ]

    benchmarks, data_rows = add_geomean_column(benchmarks, data_rows)
    data = np.array(data_rows, dtype=object)

    num_benchmarks = len(benchmarks)
    num_methods = len(methods)

    group_spacing = 1.18
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.96
    bar_width = total_width / num_methods
    placeholder_height = 0.8

    fig, ax = plt.subplots(figsize=(12.0, 4.45))

    for method_idx, method in enumerate(methods):
        offset = (method_idx - (num_methods - 1) / 2) * bar_width
        style = METHOD_STYLES[method]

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
                        fontsize=12.0,
                        fontweight="bold",
                        rotation=0,
                        clip_on=False,
                    )

    ax.set_ylabel("Match Rate (%)", fontweight="bold")

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    ax.set_ylim(0, 116)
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
        style = METHOD_STYLES[method]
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
        ncol=4,
        columnspacing=0.78,
        handlelength=1.05,
        handletextpad=0.32,
        borderaxespad=0.0,
        fontsize=16,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout()

    output_pdf = "benchmark_match_rate_gcc_o3.pdf"
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.025)
    plt.close(fig)

    print(f"Saved figure to: {output_pdf}")


if __name__ == "__main__":
    main()