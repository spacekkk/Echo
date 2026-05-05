#!/usr/bin/env python3
import argparse
import json
import os
from typing import Any, Dict, List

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


def compute_final_best_so_far_edit_distance(
    data: Dict[str, Any],
    source_name: str,
) -> float:
    """
    For each task, use min(dists), then average across tasks.
    """
    best_dists: List[float] = []

    for task_id, item in data.items():
        dists = get_dists(item, task_id, source_name)

        if not dists:
            continue

        best_dists.append(min(float(d) for d in dists))

    if not best_dists:
        return 0.0

    return sum(best_dists) / len(best_dists)


def configure_paper_style():
    plt.rcParams.update(
        {
            "font.size": 10,
            "axes.labelsize": 10,
            "axes.titlesize": 10,
            "legend.fontsize": 7,
            "xtick.labelsize": 9,
            "ytick.labelsize": 9,
            "figure.figsize": (4.8, 2.8),
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 0.8,
            "lines.linewidth": 1.8,
            "legend.frameon": False,
        }
    )


def plot_dist_vs_nd(
    nd_values: List[int],
    nr_values: List[int],
    edit_dists: List[float],
    output_path: str,
):
    configure_paper_style()

    # Fixed canvas and fixed axes box.
    fig = plt.figure(figsize=(4.8, 2.8))
    ax = fig.add_axes([0.15, 0.18, 0.80, 0.62])

    ax.plot(
        nd_values,
        edit_dists,
        marker="o",
        markersize=4,
        linewidth=1.8,
        color="#1f77b4",
    )

    best_idx = min(range(len(edit_dists)), key=lambda i: edit_dists[i])
    best_nd = nd_values[best_idx]
    best_nr = nr_values[best_idx]
    best_dist = edit_dists[best_idx]

    ax.scatter(
        [best_nd],
        [best_dist],
        s=36,
        color="#1f77b4",
        edgecolor="black",
        linewidth=0.6,
        zorder=4,
    )

    ax.annotate(
        f"ND={best_nd}, NR={best_nr}\n{best_dist:.3f}",
        xy=(best_nd, best_dist),
        xytext=(6, 8),
        textcoords="offset points",
        fontsize=8,
        ha="left",
        va="bottom",
    )

    ax.set_xlabel("Number of ND rounds")
    ax.set_ylabel("Final edit distance")

    ax.set_xticks(nd_values)

    ax.grid(
        True,
        which="major",
        linestyle=":",
        linewidth=0.6,
        alpha=0.55,
    )

    fig.savefig(output_path, bbox_inches=None)
    print(f"Saved figure to: {output_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Plot final best-so-far edit distance versus number of ND rounds."
    )

    parser.add_argument(
        "--bench",
        default="human_eval",
        help="Benchmark name used in filenames.",
    )

    parser.add_argument(
        "--records_dir",
        default="records",
        help="Directory containing record JSON files.",
    )

    parser.add_argument(
        "--xs",
        nargs="+",
        type=int,
        default=[1, 10, 20, 30, 40, 100],
        help="Values of ND. NR is computed as total_rounds - ND.",
    )

    parser.add_argument(
        "--total_rounds",
        type=int,
        default=100,
        help="Total ND + NR value.",
    )

    parser.add_argument(
        "--init_repeat",
        type=int,
        default=10,
        help="ND repeat value in filename.",
    )

    parser.add_argument(
        "--repair_repeat",
        type=int,
        default=2,
        help="NR repeat value in filename.",
    )

    parser.add_argument(
        "--output",
        default="human_eval_dist_vs_nd.pdf",
        help="Output figure path.",
    )

    args = parser.parse_args()

    nd_values: List[int] = []
    nr_values: List[int] = []
    edit_dists: List[float] = []

    for nd in args.xs:
        nr = args.total_rounds - nd

        if nr < 0:
            raise ValueError(f"Invalid ND={nd}: NR={nr} < 0.")

        path = os.path.join(
            args.records_dir,
            (
                f"{args.bench}_pdec-nd_{args.init_repeat}_{nd}"
                f"_pdec-nr_{args.repair_repeat}_{nr}_repair.json"
            ),
        )

        if not os.path.exists(path):
            raise FileNotFoundError(f"Cannot find file: {path}")

        data = load_json(path)
        final_dist = compute_final_best_so_far_edit_distance(data, path)

        nd_values.append(nd)
        nr_values.append(nr)
        edit_dists.append(final_dist)

        print(
            f"ND={nd}, NR={nr}, "
            f"final_best_edit_distance={final_dist:.4f}, "
            f"file={path}"
        )

    print("\nFinal best-so-far edit distances:")
    print("ND\tNR\tEditDist")
    for nd, nr, dist in zip(nd_values, nr_values, edit_dists):
        print(f"{nd}\t{nr}\t{dist:.4f}")

    plot_dist_vs_nd(
        nd_values=nd_values,
        nr_values=nr_values,
        edit_dists=edit_dists,
        output_path=args.output,
    )


if __name__ == "__main__":
    main()