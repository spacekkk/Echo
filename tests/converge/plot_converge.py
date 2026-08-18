#!/usr/bin/env python3
import argparse
import json
import os
from typing import Any, Dict, List, Optional, Tuple

import matplotlib.pyplot as plt


# ============================================================
# Common utilities
# ============================================================

def load_json(path: str) -> Dict[str, Any]:
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def check_file_exists(path: str):
    if not os.path.exists(path):
        raise FileNotFoundError(f"Cannot find file: {path}")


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


def get_saved_metrics(data: Dict[str, Any], source_name: str) -> Dict[str, List[float]]:
    metrics = data.get("__metrics__")
    if not isinstance(metrics, dict):
        raise ValueError(f"{source_name} does not contain a valid '__metrics__' object.")
    result = {}
    for name in ("match_rate", "edit_dist"):
        values = metrics.get(name)
        if not isinstance(values, list) or not values:
            raise ValueError(f"{source_name} has no valid __metrics__.{name} list.")
        result[name] = [float(value) for value in values]
    if len(result["match_rate"]) != len(result["edit_dist"]):
        raise ValueError(f"Metric lengths differ in {source_name}.")
    return result


def infer_max_samples(data: Dict[str, Any], source_name: str) -> int:
    max_len = 0
    for task_id, item in data.items():
        if task_id == "__metrics__":
            continue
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
      its matched state is carried forward implicitly.
    """
    if not data:
        return []

    total_tasks = sum(task_id != "__metrics__" for task_id in data)
    match_counts = [0] * max_samples

    for task_id, item in data.items():
        if task_id == "__metrics__":
            continue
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


def compute_final_best_so_far_edit_distance(
    data: Dict[str, Any],
    source_name: str,
) -> float:
    """
    For each task, use min(dists), then average across tasks.
    """
    best_dists: List[float] = []

    for task_id, item in data.items():
        if task_id == "__metrics__":
            continue
        dists = get_dists(item, task_id, source_name)

        if not dists:
            continue

        best_dists.append(min(float(d) for d in dists))

    if not best_dists:
        return 0.0

    return sum(best_dists) / len(best_dists)


def configure_paper_style(
    legend_fontsize: int = 8,
    line_width: float = 1.8,
):
    plt.rcParams.update(
        {
            "font.size": 10,
            "axes.labelsize": 10,
            "axes.titlesize": 10,
            "legend.fontsize": legend_fontsize,
            "xtick.labelsize": 9,
            "ytick.labelsize": 9,
            "figure.figsize": (4.0, 2.8),
            "figure.dpi": 120,
            "savefig.dpi": 300,
            "savefig.bbox": "standard",
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 0.8,
            "lines.linewidth": line_width,
            "legend.frameon": False,
        }
    )


def display_nd_nr(
    nd: int,
    nr: int,
    scale: int,
) -> Tuple[int, int]:
    """
    Display-only scaling for ND/NR values.

    User requested: ND and NR numeric display should be multiplied by 10.
    This does not change filenames or computation, only labels/annotations/x-axis display.
    """
    return nd * scale, nr * scale


# ============================================================
# Figure A:
# LLM4Decompile variants vs Ours
# ============================================================

def load_and_compute_curve(json_path: str, max_samples: int) -> List[float]:
    data = load_json(json_path)
    return get_saved_metrics(data, json_path)["match_rate"][:max_samples]


def plot_fig_a_llm4dec_vs_ours(
    curves: List[Tuple[str, List[float], str, str, float]],
    output_path: str,
):
    configure_paper_style(legend_fontsize=8, line_width=1.8)

    # Use fixed figure size and fixed axes box.
    # This prevents the first PDF from becoming narrower due to tight cropping.
    fig = plt.figure(figsize=(4.0, 2.8))
    ax = fig.add_axes([0.18, 0.18, 0.77, 0.62])

    non_empty_curves = [
        (label, rates, color, linestyle, linewidth)
        for label, rates, color, linestyle, linewidth in curves
        if rates
    ]
    if not non_empty_curves:
        raise ValueError("No valid curves to plot for Figure A.")

    max_x = max(len(rates) for _, rates, _, _, _ in non_empty_curves)

    curve_map = {}

    markers = ["o", "s", "^"]
    for curve_idx, (label, rates, color, linestyle, linewidth) in enumerate(curves):
        if not rates:
            continue

        xs = list(range(1, len(rates) + 1))
        curve_map[label] = (rates, color, linestyle)

        ax.plot(
            xs,
            rates,
            linestyle="-",
            linewidth=linewidth,
            color=color,
            marker=markers[curve_idx % len(markers)],
            markersize=3.2,
            markevery=max(1, len(rates) // 10),
            markerfacecolor="white",
            markeredgewidth=0.8,
            label=label,
        )

    ax.set_xlabel("Rounds")
    ax.set_ylabel("Match Rate")

    ax.set_xlim(1, max_x)
    ax.set_ylim(0.0, 1.02)

    ax.grid(
        True,
        which="major",
        color="#d9d9d9",
        linestyle="-",
        linewidth=0.55,
        alpha=0.75,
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

    # Do not use tight_layout() or bbox_inches="tight".
    # Otherwise the saved PDF width depends on labels/legend and may not align.
    fig.savefig(output_path, bbox_inches=None)
    plt.close(fig)
    print(f"Saved Figure A to: {output_path}")


def generate_fig_a(args):
    input_paths = [
        args.llm4dec_13b_v15_json,
        args.llm4dec_67b_v15_json,
        args.ours_json,
    ]

    for path in input_paths:
        check_file_exists(path)

    llm4dec_67b_v15_rates = load_and_compute_curve(
        json_path=args.llm4dec_67b_v15_json,
        max_samples=args.max_samples_a,
    )

    llm4dec_13b_v15_rates = load_and_compute_curve(
        json_path=args.llm4dec_13b_v15_json,
        max_samples=args.max_samples_a,
    )

    ours_rates = load_and_compute_curve(
        json_path=args.ours_json,
        max_samples=args.max_samples_a,
    )

    v15_color = "#4D4D4D"       # dark gray, L4D 6.7B
    v15_13b_color = "#9E9E9E"   # light gray, L4D 1.3B
    ours_color = "#0072B2"      # blue, Ours

    plot_fig_a_llm4dec_vs_ours(
        curves=[
            ("L4D-v1-6.7B", llm4dec_67b_v15_rates, v15_color, "-", 2.0),
            ("L4D-v1-1.3B", llm4dec_13b_v15_rates, v15_13b_color, "-", 1.8),
            ("Ours-ND-1.3B", ours_rates, ours_color, "-", 2.4),
        ],
        output_path=args.output_a,
    )


# ============================================================
# Figure B:
# ND/NR ablation match-rate curves
# Requirement:
# - Mark best and worst convergence values.
# - ND/NR display values multiplied by 10.
# ============================================================

def plot_fig_b_nd_nr_ablation_curves(
    curves: List[Tuple[str, int, int, int, List[float]]],
    output_path: str,
):
    configure_paper_style(legend_fontsize=7, line_width=1.8)

    fig = plt.figure(figsize=(4.0, 2.8))
    ax = fig.add_axes([0.18, 0.18, 0.77, 0.62])

    non_empty_curves = [
        (label, nd_display, nr_display, synthesis_index, rates)
        for label, nd_display, nr_display, synthesis_index, rates in curves
        if rates
    ]

    if not non_empty_curves:
        raise ValueError("No valid curves to plot for Figure B.")

    max_x_axis = max(len(rates) for _, _, _, _, rates in non_empty_curves)

    # Sequential blue palette: configurations differ by tone, not line style.
    base_colors = ["#9ECAE1", "#6BAED6", "#3182BD", "#08519C"]
    markers = ["o", "s", "^", "v"]

    colors = [
        base_colors[i % len(base_colors)]
        for i in range(len(non_empty_curves))
    ]

    for idx, (label, nd_display, nr_display, synthesis_index, rates) in enumerate(non_empty_curves):
        xs_axis = list(range(1, len(rates) + 1))

        ax.plot(
            xs_axis,
            rates,
            linestyle="-",
            linewidth=1.8,
            color=colors[idx],
            marker=markers[idx],
            markersize=3.0,
            markevery=5,
            markerfacecolor="white",
            markeredgewidth=0.75,
            label=label,
        )
        ax.scatter(
            [synthesis_index],
            [rates[synthesis_index - 1]],
            marker="D",
            s=28,
            color=colors[idx],
            edgecolor="black",
            linewidth=0.6,
            label="Config synthesis" if idx == 0 else None,
            zorder=5,
        )
        if nr_display == 0:
            ax.axhline(
                y=rates[synthesis_index - 1],
                color="#8c8c8c",
                linestyle="--",
                linewidth=1.0,
                alpha=0.7,
                zorder=1,
            )

    ax.set_xlabel("Rounds")
    ax.set_ylabel("Match Rate")

    ax.set_xlim(1, max_x_axis)
    ax.set_ylim(0.2, 1.02)

    ax.grid(
        True,
        which="major",
        color="#d9d9d9",
        linestyle="-",
        linewidth=0.55,
        alpha=0.75,
    )

    handles, labels = ax.get_legend_handles_labels()
    ordered = sorted(
        zip(handles, labels),
        key=lambda item: (item[1] == "Config synthesis", item[1]),
    )
    handles, labels = zip(*ordered)
    ax.legend(
        handles,
        labels,
        loc="lower center",
        bbox_to_anchor=(0.5, 1.035),
        ncol=5,
        borderaxespad=0.0,
        handlelength=1.15,
        columnspacing=0.4,
        handletextpad=0.25,
        fontsize=7.2,
    )

    fig.savefig(output_path, bbox_inches=None)
    plt.close(fig)
    print(f"Saved Figure B to: {output_path}")


def generate_fig_b(args):
    loaded_items = []
    global_max_samples = 0

    for nd in args.xs:
        nr = args.total_rounds - nd

        if nr < 0:
            raise ValueError(f"Invalid ND={nd}: NR={nr} < 0.")

        path = os.path.join(
            args.records_dir,
            f"{args.bench}_pdec-1.3b_pipeline_{nd}_{nr}_0.phase_3.json",
        )

        check_file_exists(path)

        data = load_json(path)
        observed_max = len(get_saved_metrics(data, path)["match_rate"])
        global_max_samples = max(global_max_samples, observed_max)

        loaded_items.append((nd, nr, path, data, observed_max))

    max_samples = (
        args.max_samples_b
        if args.max_samples_b is not None
        else global_max_samples
    )

    curves = []

    for nd, nr, path, data, observed_max in loaded_items:
        rates = get_saved_metrics(data, path)["match_rate"][:max_samples]

        nd_display, nr_display = display_nd_nr(
            nd=nd,
            nr=nr,
            scale=args.nd_nr_display_scale,
        )

        label = f"N1={nd}"
        synthesis_index = nd + 1
        if synthesis_index > len(rates):
            raise ValueError(f"Config synthesis point is missing in {path}.")
        curves.append((label, nd_display, nr_display, synthesis_index, rates))

        print(
            f"{label}: raw_ND={nd}, raw_NR={nr}, "
            f"observed_max={observed_max}, "
            f"plotted_samples={max_samples}, "
            f"final_match_rate={rates[-1]:.4f}, "
            f"file={path}"
        )

    plot_fig_b_nd_nr_ablation_curves(
        curves=curves,
        output_path=args.output_b,
    )


# ============================================================
# Figure C:
# Final best-so-far edit distance versus ND
# Requirement:
# - x-axis changed to Number of ND queries.
# - ND/NR display values multiplied by 10.
# ============================================================

def plot_fig_c_dist_vs_nd_queries(
    nd_query_values: List[int],
    nr_display_values: List[int],
    edit_dists: List[float],
    output_path: str,
):
    configure_paper_style(legend_fontsize=7, line_width=1.8)

    fig = plt.figure(figsize=(4.0, 2.8))
    ax = fig.add_axes([0.18, 0.18, 0.77, 0.62])

    ax.plot(
        nd_query_values,
        edit_dists,
        marker="o",
        markersize=4,
        linewidth=1.8,
        color="#1f77b4",
    )

    ax.set_xlabel("N1 Round Limit")
    ax.set_ylabel("Final Edit Distance")

    ax.set_xticks(nd_query_values)

    ax.grid(
        True,
        which="major",
        linestyle=":",
        linewidth=0.6,
        alpha=0.55,
    )

    fig.savefig(output_path, bbox_inches=None)
    plt.close(fig)
    print(f"Saved Figure C to: {output_path}")


def generate_fig_c(args):
    nd_query_values: List[int] = []
    nr_display_values: List[int] = []
    edit_dists: List[float] = []

    for nd in args.xs:
        nr = args.total_rounds - nd

        if nr < 0:
            raise ValueError(f"Invalid ND={nd}: NR={nr} < 0.")

        path = os.path.join(
            args.records_dir,
            f"{args.bench}_pdec-1.3b_pipeline_{nd}_{nr}_0.phase_3.json",
        )

        check_file_exists(path)

        data = load_json(path)
        final_dist = get_saved_metrics(data, path)["edit_dist"][-1]

        nd_display, nr_display = display_nd_nr(
            nd=nd,
            nr=nr,
            scale=args.nd_nr_display_scale,
        )

        nd_query_values.append(nd)
        nr_display_values.append(nr_display)
        edit_dists.append(final_dist)

        print(
            f"ND={nd_display}, NR={nr_display}, "
            f"raw_ND={nd}, raw_NR={nr}, "
            f"final_best_edit_distance={final_dist:.4f}, "
            f"file={path}"
        )

    print("\nFinal best-so-far edit distances:")
    print("ND_queries\tNR_display\tEditDist")
    for nd_queries, nr_display, dist in zip(
        nd_query_values,
        nr_display_values,
        edit_dists,
    ):
        print(f"{nd_queries}\t{nr_display}\t{dist:.4f}")

    plot_fig_c_dist_vs_nd_queries(
        nd_query_values=nd_query_values,
        nr_display_values=nr_display_values,
        edit_dists=edit_dists,
        output_path=args.output_c,
    )


# ============================================================
# Figure D:
# no_repair / repair_0 / repair_1 comparison
# ============================================================

def plot_fig_d_repair_comparison(
    curves: List[Tuple[str, List[float]]],
    output_path: str,
):
    configure_paper_style(legend_fontsize=8, line_width=1.9)

    fig = plt.figure(figsize=(4.8, 2.8))
    ax = fig.add_axes([0.15, 0.18, 0.80, 0.62])

    non_empty_curves = [
        (label, rates)
        for label, rates in curves
        if rates
    ]

    if not non_empty_curves:
        raise ValueError("No valid curves to plot for Figure D.")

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

    ax.set_xlabel("Rounds")
    ax.set_ylabel("Match Rate")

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
    plt.close(fig)
    print(f"Saved Figure D to: {output_path}")


def generate_fig_d(args):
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

        check_file_exists(path)

        data = load_json(path)
        observed_max = infer_max_samples(data, path)
        global_max_samples = max(global_max_samples, observed_max)

        loaded_items.append((label, path, data, observed_max))

    max_samples = (
        args.max_samples_d
        if args.max_samples_d is not None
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

    plot_fig_d_repair_comparison(
        curves=curves,
        output_path=args.output_d,
    )


# ============================================================
# Main
# ============================================================

def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description=(
            "Generate four PDF figures: "
            "A) LLM4Decompile vs Ours, "
            "B) ND/NR ablation match-rate curves, "
            "C) final edit distance vs ND queries, "
            "D) repair comparison."
        )
    )

    # Shared args for B/C/D.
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
        default=[10, 20, 30, 40],
        help="Raw values of ND in filenames. NR is computed as total_rounds - ND.",
    )

    parser.add_argument(
        "--total_rounds",
        type=int,
        default=40,
        help="Raw total ND + NR value used in filenames.",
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
        "--nd_nr_display_scale",
        type=int,
        default=10,
        help=(
            "Display-only multiplier for ND/NR values. "
            "Default is 10, as requested."
        ),
    )

    # Figure A inputs.
    parser.add_argument(
        "--llm4dec_13b_v15_json",
        default="records/.human_eval_llm4dec-1.3b-v1.5_gcc-12_O3_10_10.json",
        help="JSON file for LLM4Decompile-1.3B-v1.5.",
    )

    parser.add_argument(
        "--llm4dec_67b_v15_json",
        default="records/.human_eval_llm4dec-6.7b-v1.5_gcc-12_O3_10_10.json",
        help="JSON file for LLM4Decompile-6.7B-v1.5.",
    )

    parser.add_argument(
        "--llm4dec_67b_v2_json",
        default="records/.human_eval_llm4dec-6.7b-v2_10_20.json",
        help="JSON file for LLM4Decompile-6.7B-v2.",
    )

    parser.add_argument(
        "--ours_json",
        default="records/human_eval_pdec-1.3b_pipeline_10_0_0.phase_3.json",
        help="JSON file for Ours.",
    )

    # Max samples.
    parser.add_argument(
        "--max_samples_a",
        type=int,
        default=100,
        help="Maximum number of records/queries to use for Figure A.",
    )

    parser.add_argument(
        "--max_samples_b",
        type=int,
        default=None,
        help=(
            "Maximum number of queries to plot for Figure B. "
            "If omitted, use the maximum observed sequence length across files."
        ),
    )

    parser.add_argument(
        "--max_samples_d",
        type=int,
        default=None,
        help=(
            "Maximum number of queries to plot for Figure D. "
            "If omitted, use the maximum observed sequence length across files."
        ),
    )

    # Outputs.
    parser.add_argument(
        "--output_a",
        default="converge_a.pdf",
        help="Output path for Figure A.",
    )

    parser.add_argument(
        "--output_b",
        default="converge_b.pdf",
        help="Output path for Figure B.",
    )

    parser.add_argument(
        "--output_c",
        default="converge_c.pdf",
        help="Output path for Figure C.",
    )

    parser.add_argument(
        "--output_d",
        default="converge_d.pdf",
        help="Output path for Figure D.",
    )

    parser.add_argument(
        "--skip_a",
        action="store_true",
        help="Skip Figure A.",
    )

    parser.add_argument(
        "--skip_b",
        action="store_true",
        help="Skip Figure B.",
    )

    parser.add_argument(
        "--skip_c",
        action="store_true",
        help="Skip Figure C.",
    )

    parser.add_argument(
        "--include_d",
        dest="skip_d",
        action="store_false",
        default=True,
        help="Also generate Figure D (by default only the first three are drawn).",
    )

    return parser


def main():
    parser = build_arg_parser()
    args = parser.parse_args()

    if not args.skip_a:
        print("\n========== Generating Figure A ==========")
        generate_fig_a(args)

    if not args.skip_b:
        print("\n========== Generating Figure B ==========")
        generate_fig_b(args)

    if not args.skip_c:
        print("\n========== Generating Figure C ==========")
        generate_fig_c(args)

    if not args.skip_d:
        print("\n========== Generating Figure D ==========")
        generate_fig_d(args)

    print("\nDone.")


if __name__ == "__main__":
    main()
