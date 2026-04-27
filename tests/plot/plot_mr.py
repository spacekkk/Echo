#!/usr/bin/env python3
import numpy as np
import matplotlib.pyplot as plt
from matplotlib import cm


def configure_paper_style():
    plt.rcParams.update(
        {
            "font.size": 13,
            "font.weight": "bold",
            "axes.labelsize": 13,
            "axes.labelweight": "bold",
            "axes.titlesize": 13,
            "axes.titleweight": "bold",
            "legend.fontsize": 10,
            "xtick.labelsize": 12,
            "ytick.labelsize": 12,
            "figure.figsize": (10.2, 3.6),
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 1.0,
            "legend.frameon": False,
        }
    )


def main():
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    methods = [
        "Ghidra",
        "GPT-5.4",
        "Claude Opus 4.6",
        "DeepSeek-R1",
        "LLM4Decompile-v1.5",
        "LLM4Decompile-v2",
        "SLaDe",
        "ForkLift",
        "Ours",
    ]

    # Rows correspond to benchmarks.
    # Columns correspond to methods.
    # Use None for missing values. None values are drawn as placeholders.
    data = [
        # Ghidra, GPT-5.4, Claude Opus 4.6, DeepSeek-R1, LLM4Decompile-v1.5,
        # LLM4Decompile-v2, SLaDe, ForkLift, Ours
        [3.1, None, None, 6.7, 11.6, 9.7, 5.5, 8.9, 74.0],    # HumanEval
        [2.0, None, None, 13.0, 22.5, 15.5, 57.5, 63.0, 90.0], # Exebench
        [0.8, None, None, 9.8, 41.1, 33.9, 34.8, 4.9, 92.0],   # Synthesis
    ]

    data = np.array(data, dtype=object)

    num_benchmarks = len(benchmarks)
    num_methods = len(methods)

    group_spacing = 1.35
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.86
    bar_width = total_width / num_methods

    # Light-to-dark blue gradient by method order.
    # Ours is darkest.
    color_positions = np.linspace(0.20, 0.88, num_methods)
    colors = [cm.Blues(pos) for pos in color_positions]

    fig, ax = plt.subplots(figsize=(10.2, 3.6))

    placeholder_height = 0.8

    for method_idx, method in enumerate(methods):
        offset = (method_idx - (num_methods - 1) / 2) * bar_width

        for bench_idx, benchmark in enumerate(benchmarks):
            value = data[bench_idx, method_idx]
            is_missing = value is None
            height = placeholder_height if is_missing else float(value)

            bar = ax.bar(
                x[bench_idx] + offset,
                height,
                width=bar_width * 0.92,
                label=method if bench_idx == 0 else None,
                color="white" if is_missing else colors[method_idx],
                edgecolor="black",
                linewidth=0.55,
                hatch="//" if is_missing else None,
            )

            if method == "Ours":
                for b in bar:
                    b.set_edgecolor("black")
                    b.set_linewidth(1.2)

    ax.set_ylabel("Match Rate (%)", fontweight="bold")

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    ax.set_ylim(0, 105)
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

    legend = ax.legend(
        loc="lower center",
        bbox_to_anchor=(0.5, 1.02),
        ncol=5,
        columnspacing=1.4,
        handlelength=1.05,
        handletextpad=0.35,
        borderaxespad=0.0,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    left_margin = total_width * 0.75
    right_margin = total_width * 0.75
    ax.set_xlim(x[0] - left_margin, x[-1] + right_margin)

    fig.tight_layout()

    output_pdf = "benchmark_match_rate_gcc_o3.pdf"
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.03)

    print(f"Saved figure to: {output_pdf}")


if __name__ == "__main__":
    main()