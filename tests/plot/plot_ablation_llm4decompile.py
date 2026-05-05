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
            f"Task {task_id} field 'dists' in {source_name} should be a list, "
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


def compute_match_rate_from_one_json(
    data: Dict[str, Any],
    max_samples: int,
    source_name: str,
) -> List[float]:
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


def load_and_compute_curve(json_path: str, max_samples: int) -> List[float]:
    data = load_json(json_path)
    return compute_match_rate_from_one_json(
        data=data,
        max_samples=max_samples,
        source_name=json_path,
    )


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
            "savefig.bbox": "tight",
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 0.8,
            "lines.linewidth": 1.8,
            "legend.frameon": False,
        }
    )


def plot_curves(
    curves: List[Tuple[str, List[float], str, str, float]],
    output_path: str,
):
    configure_paper_style()

    fig, ax = plt.subplots(figsize=(4.8, 2.8))

    non_empty_curves = [
        (label, rates, color, linestyle, linewidth)
        for label, rates, color, linestyle, linewidth in curves
        if rates
    ]
    if not non_empty_curves:
        raise ValueError("No valid curves to plot.")

    max_x = max(len(rates) for _, rates, _, _, _ in non_empty_curves)

    curve_map = {}

    for label, rates, color, linestyle, linewidth in curves:
        if not rates:
            continue

        xs = list(range(1, len(rates) + 1))
        curve_map[label] = (rates, color, linestyle)

        ax.plot(
            xs,
            rates,
            linestyle=linestyle,
            linewidth=linewidth,
            color=color,
            label=label,
        )

    convergence_labels = [
        "L4D-v2-6.7B",
        "Ours-ND-1.3B",
    ]

    # Offset in points. Use -1 and 1 as requested.
    label_offsets = {
        "L4D-v2-6.7B": -1,
        "Ours-ND-1.3B": 1,
    }

    for label in convergence_labels:
        if label not in curve_map:
            print(f"[WARN] Cannot find curve for convergence label: {label}")
            continue

        rates, color, linestyle = curve_map[label]
        final_rate = rates[-1]

        ax.axhline(
            y=final_rate,
            linestyle=linestyle,
            linewidth=0.9,
            color=color,
            alpha=0.45,
        )

        ax.annotate(
            f"{final_rate:.1%}",
            xy=(max_x, final_rate),
            xytext=(12, label_offsets[label]),
            textcoords="offset points",
            va="center",
            ha="left",
            fontsize=8,
            color=color,
            clip_on=False,
            zorder=10,
        )

    ax.set_xlabel("Number of queries")
    ax.set_ylabel("Match Rate")

    ax.set_xlim(1, max_x)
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
        bbox_to_anchor=(0.5, 1.02),
        ncol=3,
        borderaxespad=0.0,
        handlelength=2.2,
        columnspacing=1.0,
    )

    fig.tight_layout()
    fig.savefig(output_path, bbox_inches="tight", pad_inches=0.08)
    print(f"Saved figure to: {output_path}")


def check_file_exists(path: str):
    if not os.path.exists(path):
        raise FileNotFoundError(f"Cannot find file: {path}")


def main():
    parser = argparse.ArgumentParser(
        description="Plot match rate curves for LLM4Decompile variants and Ours."
    )

    parser.add_argument(
        "--llm4dec_13b_v15_json",
        default="records/.human_eval_llm4dec-1.3b-v1.5_10_40.json",
        help="JSON file for LLM4Decompile-1.3B-v1.5.",
    )

    parser.add_argument(
        "--llm4dec_13b_v2_json",
        default="records/.human_eval_llm4dec-1.3b-v2_10_40.json",
        help="JSON file for LLM4Decompile-1.3B-v2.",
    )

    parser.add_argument(
        "--llm4dec_67b_v15_json",
        default="records/.human_eval_llm4dec-6.7b-v1.5_10_50.json",
        help="JSON file for LLM4Decompile-6.7B-v1.5.",
    )

    parser.add_argument(
        "--llm4dec_67b_v2_json",
        default="records/.human_eval_llm4dec-6.7b-v2_10_40.json",
        help="JSON file for LLM4Decompile-6.7B-v2.",
    )

    parser.add_argument(
        "--ours_json",
        default="records/human_eval_pdec-nd_10_100_nd.json",
        help="JSON file for Ours.",
    )

    parser.add_argument(
        "--max_samples",
        type=int,
        default=500,
        help="Maximum number of records/queries to use per task.",
    )

    parser.add_argument(
        "--output",
        default="human_eval_match_rate_llm4dec_ours_500.pdf",
        help="Output figure path.",
    )

    args = parser.parse_args()

    input_paths = [
        args.llm4dec_13b_v15_json,
        args.llm4dec_13b_v2_json,
        args.llm4dec_67b_v15_json,
        args.llm4dec_67b_v2_json,
        args.ours_json,
    ]

    for path in input_paths:
        check_file_exists(path)

    llm4dec_13b_v15_rates = load_and_compute_curve(
        json_path=args.llm4dec_13b_v15_json,
        max_samples=args.max_samples,
    )

    llm4dec_67b_v15_rates = load_and_compute_curve(
        json_path=args.llm4dec_67b_v15_json,
        max_samples=args.max_samples,
    )

    llm4dec_13b_v2_rates = load_and_compute_curve(
        json_path=args.llm4dec_13b_v2_json,
        max_samples=args.max_samples,
    )

    llm4dec_67b_v2_rates = load_and_compute_curve(
        json_path=args.llm4dec_67b_v2_json,
        max_samples=args.max_samples,
    )

    ours_rates = load_and_compute_curve(
        json_path=args.ours_json,
        max_samples=args.max_samples,
    )

    v15_color = "#9467bd"   # purple
    v2_color = "#ff7f0e"    # orange
    ours_color = "#1f77b4"  # blue

    plot_curves(
        curves=[
            ("L4D-v1-1.3B", llm4dec_13b_v15_rates, v15_color, "-", 1.8),
            ("L4D-v1-6.7B", llm4dec_67b_v15_rates, v15_color, "--", 2.0),
            ("L4D-v2-1.3B", llm4dec_13b_v2_rates, v2_color, "-", 1.8),
            ("L4D-v2-6.7B", llm4dec_67b_v2_rates, v2_color, "--", 2.0),
            ("Ours-ND-1.3B", ours_rates, ours_color, "-", 2.4),
        ],
        output_path=args.output,
    )


if __name__ == "__main__":
    main()