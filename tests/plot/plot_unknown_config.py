#!/usr/bin/env python3
import numpy as np
import matplotlib.pyplot as plt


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


def plot_diff_one_axis(ax, title, benchmarks, diffs):
    diffs = np.array(diffs, dtype=float)
    x = np.arange(len(benchmarks))

    bars = ax.bar(
        x,
        diffs,
        width=0.55,
        color="#6baed6",
        edgecolor="#000000",
        linewidth=0.9,
    )

    ax.axhline(
        0,
        color="#000000",
        linewidth=1.0,
    )

    for bar, value in zip(bars, diffs):
        y = bar.get_height()
        va = "bottom" if value >= 0 else "top"
        offset = 0.18 if value >= 0 else -0.18

        ax.text(
            bar.get_x() + bar.get_width() / 2,
            y + offset,
            f"{value:+.1f}",
            ha="center",
            va=va,
            fontsize=10,
            fontweight="bold",
            clip_on=False,
        )

    ax.set_title(title, fontweight="bold", pad=5)

    ax.set_xticks(x)
    ax.set_xticklabels(benchmarks, fontweight="bold")

    ax.set_ylim(-4.0, 3.4)
    ax.set_yticks(np.arange(-4, 4, 1))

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


def plot_known_unknown_diff(output_pdf):
    configure_paper_style()

    benchmarks = [
        "HumanEval",
        "Exebench",
        "Synthesis",
    ]

    behavioral_diff = [
        -1.8,
        -2.5,
        2.6,
    ]

    exact_match_diff = [
        -2.7,
        -3.5,
        -0.9,
    ]

    fig, axes = plt.subplots(
        1,
        2,
        figsize=(8.8, 3.2),
        sharey=True,
    )

    plot_diff_one_axis(
        ax=axes[0],
        title="Behavioral Equivalence",
        benchmarks=benchmarks,
        diffs=behavioral_diff,
    )

    plot_diff_one_axis(
        ax=axes[1],
        title="Exact Match",
        benchmarks=benchmarks,
        diffs=exact_match_diff,
    )

    axes[0].set_ylabel("Unknown $-$ Known (%)", fontweight="bold")

    fig.tight_layout()
    fig.savefig(output_pdf, bbox_inches="tight", pad_inches=0.025)
    plt.close(fig)

    print(f"Saved figure to: {output_pdf}")


def main():
    plot_known_unknown_diff("fig_known_unknown_diff.pdf")


if __name__ == "__main__":
    main()