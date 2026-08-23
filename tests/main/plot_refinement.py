#!/usr/bin/env python3
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Patch


def configure_paper_style():
    plt.rcParams.update({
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
    })


METHOD_STYLES = {
    "Phase-2": {
        "color": "#9ecae1",
        "edgecolor": "#000000",
        "hatch": "\\\\",
        "linewidth": 0.9,
    },
    "Phase-3": {
        "color": "#6baed6",
        "edgecolor": "#000000",
        "hatch": "//",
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
    Input rows:
        0: ND
        1: ND + Phase-2
        2: ND + Phase-3
        3: ND + Phase-2 + Phase-3

    Returned rows:
        0: Phase-2
        1: Phase-3
        2: Phase-2 + Phase-3

    All improvements are measured relative to ND.
    """
    data = np.asarray(data, dtype=float)

    if data.shape[0] != 4:
        raise ValueError(
            f"Expected 4 rows, got {data.shape[0]}"
        )

    nd = data[0]

    return np.vstack([
        data[1] - nd,
        data[2] - nd,
        data[3] - nd,
    ])


def plot_diff_one_axis(
    ax,
    title,
    benchmarks,
    methods,
    diffs,
):
    diffs = np.asarray(diffs, dtype=float)

    num_benchmarks = len(benchmarks)
    num_methods = len(methods)

    group_spacing = 1.18
    x = np.arange(num_benchmarks) * group_spacing

    total_width = 0.84
    bar_width = total_width / num_methods

    for method_idx, method in enumerate(methods):
        offset = (
            method_idx - (num_methods - 1) / 2
        ) * bar_width

        style = METHOD_STYLES[method]

        bars = ax.bar(
            x + offset,
            diffs[method_idx],
            width=bar_width * 0.88,
            color=style["color"],
            edgecolor=style["edgecolor"],
            hatch=style["hatch"],
            linewidth=style["linewidth"],
            label=method,
        )

        for bar, value in zip(
            bars,
            diffs[method_idx],
        ):
            ax.text(
                bar.get_x() + bar.get_width() / 2,
                bar.get_height() + 0.28,
                f"{value:+.1f}",
                ha="center",
                va="bottom",
                fontsize=9.2,
                fontweight="bold",
                clip_on=False,
            )

    ax.set_title(
        title,
        fontweight="bold",
        pad=5,
    )

    ax.set_xticks(x)
    ax.set_xticklabels(
        benchmarks,
        fontweight="bold",
    )

    max_value = float(np.max(diffs))
    y_upper = max(
        10.0,
        np.ceil((max_value + 2.5) / 2) * 2,
    )

    ax.set_ylim(0, y_upper)
    ax.set_yticks(
        np.arange(0, y_upper + 0.1, 2)
    )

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

    margin = total_width * 0.78
    ax.set_xlim(
        x[0] - margin,
        x[-1] + margin,
    )


def plot_ablation_diff(output_pdf):
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    methods = [
        "Phase-2",
        "Phase-3",
        "Phase-2&Phase-3",
    ]

    behavioral_equivalence = [
        [75.6, 74.0, 94.6],     # ND
        [82.3, 78.0, 96.4],     # ND + Phase-2
        [88.4, 84.0, 98.2],     # ND + Phase-3
        [88.4, 85.5, 98.2],     # ND + Phase-2 + Phase-3
    ]

    exact_match = [
        [59.2, 70.0, 84.8],     # ND
        [73.2, 74.0, 91.1],     # ND + Phase-2
        [68.9, 80.0, 88.4],     # ND + Phase-3
        [78.1, 82.5, 92.0],     # ND + Phase-2 + Phase-3
    ]

    exact_match_diff = compute_diffs(
        exact_match
    )

    behavioral_diff = compute_diffs(
        behavioral_equivalence
    )

    fig, axes = plt.subplots(
        1,
        2,
        figsize=(10.8, 3.3),
        sharey=False,
    )

    # Exact Match first.
    plot_diff_one_axis(
        ax=axes[0],
        title="Exact Match",
        benchmarks=benchmarks,
        methods=methods,
        diffs=exact_match_diff,
    )

    plot_diff_one_axis(
        ax=axes[1],
        title="Behavioral Equivalence",
        benchmarks=benchmarks,
        methods=methods,
        diffs=behavioral_diff,
    )

    axes[0].set_ylabel(
        "Improvement (%)",
        fontweight="bold",
    )

    legend_handles = [
        Patch(
            facecolor=METHOD_STYLES[method]["color"],
            edgecolor=METHOD_STYLES[method]["edgecolor"],
            hatch=METHOD_STYLES[method]["hatch"],
            linewidth=METHOD_STYLES[method]["linewidth"],
            label=method,
        )
        for method in methods
    ]

    legend = fig.legend(
        handles=legend_handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.035),
        ncol=3,
        columnspacing=1.35,
        handlelength=1.25,
        handletextpad=0.4,
        borderaxespad=0.0,
    )

    for text in legend.get_texts():
        text.set_fontweight("bold")

    fig.tight_layout(
        rect=(0, 0, 1, 0.90),
        w_pad=2.4,
    )

    fig.savefig(
        output_pdf,
        bbox_inches="tight",
        pad_inches=0.03,
    )

    plt.close(fig)

    print(f"Saved figure to: {output_pdf}")


def main():
    plot_ablation_diff(
        "fig_refinement_diff.pdf"
    )


if __name__ == "__main__":
    main()