#!/usr/bin/env python3
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Patch


def configure_paper_style():
    plt.rcParams.update(
        {
            "font.size": 13,
            "font.weight": "bold",
            "axes.labelsize": 14,
            "axes.labelweight": "bold",
            "axes.titlesize": 14,
            "axes.titleweight": "bold",
            "legend.fontsize": 11,
            "xtick.labelsize": 12,
            "ytick.labelsize": 12,
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 1.1,
            "legend.frameon": False,
        }
    )


METHOD_STYLES = {
    "Phase-2": {
        "color": "#6baed6",
        "edgecolor": "#000000",
        "hatch": "\\\\",
        "linewidth": 0.9,
    },
    "Phase-2&Phase-3": {
        "color": "#08519c",
        "edgecolor": "#000000",
        "hatch": "",
        "linewidth": 1.15,
    },
}


def compute_diffs(data):
    """
    Original data shape:
        3 methods x num_benchmarks

    Rows:
        0: ND
        1: ND+Phase-2
        2: ND+Phase-2+Phase-3

    Returned diff shape:
        2 methods x num_benchmarks

    Rows:
        0: Phase-2    = ND+Phase-2    - ND
        1: Phase-2+Phase-3 = ND+Phase-2+Phase-3 - ND
    """
    data = np.array(data, dtype=float)

    nd = data[0]
    nd_nr = data[1]
    nd_nr_rr = data[2]

    nr_diff = nd_nr - nd
    nr_rr_diff = nd_nr_rr - nd

    return np.vstack([nr_diff, nr_rr_diff])


def plot_diff_one_axis(ax, title, benchmarks, methods, diffs):
    """
    diffs shape:
        num_methods x num_benchmarks
    """
    diffs = np.array(diffs, dtype=float)

    num_benchmarks = len(benchmarks)
    num_methods = len(methods)

    group_spacing = 1.05
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.56
    bar_width = total_width / num_methods

    for method_idx, method in enumerate(methods):
        offset = (method_idx - (num_methods - 1) / 2) * bar_width
        style = METHOD_STYLES[method]

        bars = ax.bar(
            x + offset,
            diffs[method_idx],
            width=bar_width * 0.90,
            color=style["color"],
            edgecolor=style["edgecolor"],
            hatch=style["hatch"],
            linewidth=style["linewidth"],
            label=method,
        )

        for bar, value in zip(bars, diffs[method_idx]):
            ax.text(
                bar.get_x() + bar.get_width() / 2,
                bar.get_height() + 0.25,
                f"{value:+.1f}",
                ha="center",
                va="bottom",
                fontsize=9.5,
                fontweight="bold",
                clip_on=False,
            )

    ax.set_title(title, fontweight="bold", pad=5)

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    max_value = float(np.max(diffs))
    y_upper = max(10.0, max_value + 2.2)

    ax.set_ylim(0, y_upper)
    ax.set_yticks(np.arange(0, y_upper + 0.1, 2))

    for tick in ax.get_yticklabels():
        tick.set_fontweight("bold")

    ax.grid(
        True,
        axis="y",
        linestyle=":",
        linewidth=0.8,
        alpha=0.65,
    )
    ax.set_axisbelow(True)

    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.spines["left"].set_linewidth(1.1)
    ax.spines["bottom"].set_linewidth(1.1)

    left_margin = total_width * 0.75
    right_margin = total_width * 0.75
    ax.set_xlim(x[0] - left_margin, x[-1] + right_margin)


def plot_ablation_diff(output_pdf):
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    methods = [
        "Phase-2",
        "Phase-2&Phase-3",
    ]

    behavioral_equivalence = [
        [75.6, 74, 94.6],  # ND
        [82.3, 78, 96.4],  # ND+Phase-2
        [88.4, 85.5, 98.2],  # ND+Phase-2+Phase-3
    ]

    exact_match = [
        [59.2, 70, 84.8],   # ND
        [73.2, 74, 91.1],   # ND+Phase-2
        [78.1, 82.5, 92],   # ND+Phase-2+Phase-3
    ]

    behavioral_diff = compute_diffs(behavioral_equivalence)
    exact_match_diff = compute_diffs(exact_match)

    fig, axes = plt.subplots(
        1,
        2,
        figsize=(8.8, 3.2),
        sharey=False,
    )

    plot_diff_one_axis(
        ax=axes[0],
        title="Behavioral Equivalence",
        benchmarks=benchmarks,
        methods=methods,
        diffs=behavioral_diff,
    )

    plot_diff_one_axis(
        ax=axes[1],
        title="Exact Match",
        benchmarks=benchmarks,
        methods=methods,
        diffs=exact_match_diff,
    )

    axes[0].set_ylabel("Improvement (%)", fontweight="bold")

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

    legend = fig.legend(
        handles=legend_handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.04),
        ncol=2,
        columnspacing=1.2,
        handlelength=1.15,
        handletextpad=0.35,
        borderaxespad=0.0,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout(rect=(0, 0, 1, 0.92))
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.025)
    plt.close(fig)

    print(f"Saved figure to: {output_pdf}")


def main():
    plot_ablation_diff("fig_refinement_diff.pdf")


if __name__ == "__main__":
    main()