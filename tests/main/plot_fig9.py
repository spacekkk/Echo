#!/usr/bin/env python3
"""Plot the relationship between prediction correctness and distance."""

import argparse
import csv
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


SCRIPT_DIR = Path(__file__).resolve().parent

BENCHMARK_ORDER = [
    "exebench",
    "human_eval",
    "synthesis",
]

BENCHMARK_LABELS = {
    "exebench": "ExeBench",
    "human_eval": "HumanEval",
    "synthesis": "Synthesis",
}

BENCHMARK_MARKERS = {
    "exebench": "o",
    "human_eval": "s",
    "synthesis": "^",
}


def configure_style():
    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.size": 10,
        "axes.labelsize": 11,
        "axes.titlesize": 11,
        "legend.fontsize": 9,
        "xtick.labelsize": 9,
        "ytick.labelsize": 9,
        "axes.linewidth": 0.8,
        "lines.linewidth": 1.8,
        "figure.dpi": 150,
        "savefig.dpi": 300,
        "pdf.fonttype": 42,
        "ps.fonttype": 42,
    })


def read_data(path):
    data = {}

    with path.open(newline="", encoding="utf-8") as stream:
        reader = csv.DictReader(stream)
        required = {"benchmark", "record_dist", "correct"}
        missing = required.difference(reader.fieldnames or [])

        if missing:
            raise ValueError(
                f"Missing CSV columns: {', '.join(sorted(missing))}"
            )

        for row in reader:
            if row["record_dist"] in ("", "None"):
                continue

            benchmark = row["benchmark"]
            data.setdefault(benchmark, [[], []])

            data[benchmark][0].append(
                float(row["record_dist"])
            )
            data[benchmark][1].append(
                int(row["correct"])
            )

    return {
        name: (
            np.asarray(values[0]),
            np.asarray(values[1]),
        )
        for name, values in data.items()
    }


def wilson_interval(successes, totals, z=1.96):
    rate = successes / totals
    denominator = 1.0 + z**2 / totals

    center = (
        rate + z**2 / (2.0 * totals)
    ) / denominator

    radius = (
        z
        * np.sqrt(
            rate * (1.0 - rate) / totals
            + z**2 / (4.0 * totals**2)
        )
        / denominator
    )

    return center - radius, center + radius


def bin_accuracy(distances, correct, edges):
    indices = np.clip(
        np.digitize(
            distances,
            edges,
            right=False,
        ) - 1,
        0,
        len(edges) - 2,
    )

    totals = np.bincount(
        indices,
        minlength=len(edges) - 1,
    )

    successes = np.bincount(
        indices,
        weights=correct,
        minlength=len(edges) - 1,
    )

    valid = totals > 0

    rates = np.full(
        len(totals),
        np.nan,
    )
    lower = np.full(
        len(totals),
        np.nan,
    )
    upper = np.full(
        len(totals),
        np.nan,
    )

    rates[valid] = (
        successes[valid]
        / totals[valid]
    )

    lower[valid], upper[valid] = wilson_interval(
        successes[valid],
        totals[valid],
    )

    return totals, rates, lower, upper


def plot(input_path, output_stem, bins):
    configure_style()

    datasets = read_data(input_path)

    if not datasets:
        raise ValueError(
            f"No usable rows found in {input_path}"
        )

    all_distances = np.concatenate([
        values[0]
        for values in datasets.values()
    ])

    x_min = min(
        0.0,
        float(all_distances.min()),
    )
    x_max = max(
        1.0,
        float(all_distances.max()),
    )

    edges = np.linspace(
        x_min,
        x_max,
        bins + 1,
    )
    centers = (
        edges[:-1] + edges[1:]
    ) / 2.0

    fig, ax = plt.subplots(
        figsize=(5.8, 3.5),
        constrained_layout=True,
    )

    order = (
        BENCHMARK_ORDER
        + sorted(
            set(datasets) - set(BENCHMARK_ORDER)
        )
    )

    # Same sequential colormap, progressing from light to dark.
    cmap = plt.get_cmap("Blues")
    color_positions = np.linspace(
        0.45,
        0.90,
        max(len(order), 2),
    )

    colors = {
        benchmark: cmap(color_positions[i])
        for i, benchmark in enumerate(order)
    }

    fallback_markers = [
        "D",
        "v",
        "P",
        "X",
        "<",
        ">",
    ]

    for index, benchmark in enumerate(order):
        if benchmark not in datasets:
            continue

        distances, correct = datasets[benchmark]

        totals, rates, lower, upper = bin_accuracy(
            distances,
            correct,
            edges,
        )

        color = colors[benchmark]
        marker = BENCHMARK_MARKERS.get(
            benchmark,
            fallback_markers[index % len(fallback_markers)],
        )
        label = BENCHMARK_LABELS.get(
            benchmark,
            benchmark,
        )

        valid = totals > 0

        ax.fill_between(
            centers[valid],
            lower[valid] * 100,
            upper[valid] * 100,
            color=color,
            alpha=0.13,
            linewidth=0,
        )

        ax.plot(
            centers[valid],
            rates[valid] * 100,
            color=color,
            marker=marker,
            markersize=4.8,
            markerfacecolor="white",
            markeredgecolor=color,
            markeredgewidth=1.2,
            label=label,
        )

    ax.set_xlabel(
        "Assembly Edit Distance"
    )
    ax.set_ylabel(
        "Correctness Rate (%)"
    )

    ax.set_xlim(
        x_min,
        x_max,
    )
    ax.set_ylim(
        0,
        100,
    )

    ax.set_xticks(
        np.linspace(
            x_min,
            x_max,
            6,
        )
    )
    ax.set_yticks(
        np.arange(
            0,
            101,
            20,
        )
    )

    ax.grid(
        axis="y",
        linestyle="--",
        linewidth=0.7,
        alpha=0.65,
    )
    ax.set_axisbelow(True)

    # Full bounding box.
    for spine in ax.spines.values():
        spine.set_visible(True)
        spine.set_linewidth(0.8)

    # Horizontal legend.
    ax.legend(
        frameon=False,
        loc="lower center",
        bbox_to_anchor=(0.5, 1.01),
        ncol=len(datasets),
        handlelength=2.0,
        columnspacing=1.4,
        handletextpad=0.5,
        borderaxespad=0.0,
    )

    output_stem.parent.mkdir(
        parents=True,
        exist_ok=True,
    )

    destination = output_stem.with_suffix(
        ".pdf"
    )

    fig.savefig(
        destination,
        bbox_inches="tight",
    )

    print(
        f"Saved {destination}"
    )

    plt.close(fig)


def parse_args():
    parser = argparse.ArgumentParser(
        description=__doc__
    )

    parser.add_argument(
        "--input",
        type=Path,
        default=SCRIPT_DIR / "csv" / "correctness_vs_dist.csv",
        help=(
            "Raw per-prediction CSV generated by "
            "eval_correctness_vs_dist.py"
        ),
    )

    parser.add_argument(
        "--output",
        type=Path,
        default=SCRIPT_DIR / "correctness_vs_dist",
        help="Output path stem (.pdf is appended)",
    )

    parser.add_argument(
        "--bins",
        type=int,
        default=25,
        help="Number of distance bins",
    )

    return parser.parse_args()


def main():
    args = parse_args()

    if args.bins < 2:
        raise ValueError(
            "--bins must be at least 2"
        )

    plot(
        args.input,
        args.output,
        args.bins,
    )


if __name__ == "__main__":
    main()
