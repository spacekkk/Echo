#!/usr/bin/env python3
import argparse
import json
import os
from typing import Any, Dict, List, Tuple

import matplotlib.pyplot as plt


def load_json(path: str) -> Dict[str, Any]:
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def get_dists(item: Dict[str, Any], task_id: str, source_name: str) -> List[Any]:
    if "dists" not in item:
        raise ValueError(f"Task {task_id} in {source_name} does not contain 'dists'.")

    dists = item["dists"]
    if not isinstance(dists, list):
        raise ValueError(
            f"Task {task_id} field 'dists' should be a list, "
            f"but got {type(dists).__name__}."
        )

    if "preds" in item:
        preds = item["preds"]
        if isinstance(preds, list) and len(preds) != len(dists):
            raise ValueError(
                f"Task {task_id} in {source_name} has len(preds)={len(preds)} "
                f"but len(dists)={len(dists)}."
            )

    return dists


def infer_max_samples(data: Dict[str, Any], source_name: str) -> int:
    max_len = 0
    for task_id, item in data.items():
        dists = get_dists(item, task_id, source_name)
        max_len = max(max_len, len(dists))
    return max_len


def compute_match_rate_from_one_json(
    data: Dict[str, Any],
    max_samples: int,
    source_name: str,
) -> List[float]:
    """
    Compute cumulative exact match rate.

    Rule:
    - Once dist == 0 appears for a task, the task is counted as matched
      for this query and all later queries.
    - If a task has fewer than max_samples records due to early stop,
      its state is carried forward implicitly.
    """
    if not data:
        return []

    total_tasks = len(data)
    match_counts = [0] * max_samples

    for task_id, item in data.items():
        dists = get_dists(item, task_id, source_name)
        dists = dists[:max_samples]

        first_match_idx = None
        for i, dist in enumerate(dists):
            if dist == 0:
                first_match_idx = i
                break

        if first_match_idx is not None:
            for i in range(first_match_idx, max_samples):
                match_counts[i] += 1

    return [count / total_tasks for count in match_counts]


def configure_paper_style():
    plt.rcParams.update(
        {
            "font.size": 10,
            "axes.labelsize": 10,
            "axes.titlesize": 10,
            "legend.fontsize": 8,
            "xtick.labelsize": 9,
            "ytick.labelsize": 9,
            "figure.figsize": (4.8, 2.8),
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 0.8,
            "lines.linewidth": 1.9,
            "legend.frameon": False,
        }
    )


def plot_curves(
    curves: List[Tuple[str, List[float]]],
    output_path: str,
):
    configure_paper_style()

    fig = plt.figure(figsize=(4.8, 2.8))
    ax = fig.add_axes([0.15, 0.18, 0.80, 0.62])

    non_empty_curves = [
        (label, rates)
        for label, rates in curves
        if rates
    ]

    if not non_empty_curves:
        raise ValueError("No valid curves to plot.")

    max_x_axis = max(len(rates) for _, rates in non_empty_curves)

    styles = {
        "no_repair": {
            "color": "#ff7f0e",
            "linestyle": "-",
            "marker": "o",
        },
        "repair_0": {
            "color": "#2ca02c",
            "linestyle": "-",
            "marker": "s",
        },
        "repair_1": {
            "color": "#1f77b4",
            "linestyle": "-",
            "marker": "^",
        },
    }

    for label, rates in non_empty_curves:
        xs_axis = list(range(1, len(rates) + 1))
        style = styles.get(
            label,
            {
                "color": None,
                "linestyle": "-",
                "marker": None,
            },
        )

        # Add sparse markers to keep the figure clean.
        marker_every = max(1, len(rates) // 10)

        ax.plot(
            xs_axis,
            rates,
            linestyle=style["linestyle"],
            linewidth=1.9,
            color=style["color"],
            marker=style["marker"],
            markersize=3.2,
            markevery=marker_every,
            label=label,
        )

    ax.set_xlabel("Number of queries")
    ax.set_ylabel("Exact Match Rate")

    ax.set_xlim(1, max_x_axis)
    ax.set_ylim(0.0, 1.02)

    ax.grid(
        True,
        which="major",
        linestyle=":",
        linewidth=0.6,
        alpha=0.55,
    )

    ax.legend(
        loc="lower center",
        bbox_to_anchor=(0.5, 1.04),
        ncol=3,
        borderaxespad=0.0,
        handlelength=1.8,
        columnspacing=0.8,
        handletextpad=0.4,
        fontsize=8,
    )

    fig.savefig(output_path, bbox_inches=None)
    print(f"Saved figure to: {output_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Plot match-rate curves for no_repair, repair_0, and repair_1."
    )

    parser.add_argument(
        "--records_dir",
        default="records",
        help="Directory containing record JSON files.",
    )

    parser.add_argument(
        "--max_samples",
        type=int,
        default=None,
        help=(
            "Maximum number of queries to plot. "
            "If omitted, use the maximum observed sequence length across files."
        ),
    )

    parser.add_argument(
        "--output",
        default="human_eval_repair_comparison_mr_curves.pdf",
        help="Output figure path.",
    )

    args = parser.parse_args()

    files = [
        (
            "no_repair",
            "human_eval_pdec-nd_10_100_pdec-nr_2_0_repair.json",
        ),
        (
            "repair_0",
            "human_eval_pdec-nd_10_10_pdec-nr_2_90_repair.json",
        ),
        (
            "repair_1",
            "human_eval_pdec-nd_10_10_repair_v1_2_90_repair.json",
        ),
    ]

    loaded_items = []
    global_max_samples = 0

    for label, filename in files:
        path = os.path.join(args.records_dir, filename)

        if not os.path.exists(path):
            raise FileNotFoundError(f"Cannot find file: {path}")

        data = load_json(path)
        observed_max = infer_max_samples(data, path)
        global_max_samples = max(global_max_samples, observed_max)

        loaded_items.append((label, path, data, observed_max))

    max_samples = (
        args.max_samples
        if args.max_samples is not None
        else global_max_samples
    )

    curves = []

    for label, path, data, observed_max in loaded_items:
        rates = compute_match_rate_from_one_json(
            data=data,
            max_samples=max_samples,
            source_name=path,
        )

        curves.append((label, rates))

        print(
            f"{label}: observed_max={observed_max}, "
            f"plotted_samples={max_samples}, "
            f"final_match_rate={rates[-1]:.4f}, "
            f"file={path}"
        )

    plot_curves(
        curves=curves,
        output_path=args.output,
    )


if __name__ == "__main__":
    main()