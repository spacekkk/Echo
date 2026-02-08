#!/usr/bin/env python3
# -*- coding: utf-8 -*-

import json
import math
import argparse
from pathlib import Path

import numpy as np
import matplotlib.pyplot as plt


def wilson_ci(k, n, z=1.96):
    if n == 0:
        return (np.nan, np.nan)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = (z * math.sqrt((p * (1 - p) + z**2 / (4 * n)) / n)) / denom
    lo = max(0.0, center - half)
    hi = min(1.0, center + half)
    return lo, hi


def load_flatten(ref_eval_path: str):
    data = json.loads(Path(ref_eval_path).read_text(encoding="utf-8"))
    all_dists = []
    all_valids = []

    for task_name, task_dict in data.items():
        if not isinstance(task_dict, dict):
            continue
        if "dists" not in task_dict or "valids" not in task_dict:
            continue
        dists = task_dict["dists"]
        valids = task_dict["valids"]
        if dists is None or valids is None:
            continue
        if len(dists) != len(valids) or len(dists) == 0:
            continue
        all_dists.extend(dists)
        all_valids.extend(valids)

    d = np.asarray(all_dists, dtype=float)
    v = np.asarray(all_valids, dtype=int)
    return d, v


def bin_stats(
    dists,
    valids,
    bin_width=0.05,
    dist_min=0,
    dist_max=1,
    min_count=10,
):

    edges = np.arange(dist_min, dist_max + bin_width * 1.0001, bin_width)
    idx = np.digitize(dists, edges, right=False) - 1
    nb = len(edges) - 1

    centers, acc, cnt, ci_lo, ci_hi = [], [], [], [], []

    for b in range(nb):
        m = idx == b
        n = int(np.sum(m))
        if n == 0:
            continue
        k = int(np.sum(valids[m]))

        c = (edges[b] + edges[b + 1]) / 2
        p = k / n
        lo, hi = wilson_ci(k, n)

        centers.append(c)
        acc.append(p)
        cnt.append(n)
        ci_lo.append(lo)
        ci_hi.append(hi)

    centers = np.asarray(centers)
    acc = np.asarray(acc)
    cnt = np.asarray(cnt)
    ci_lo = np.asarray(ci_lo)
    ci_hi = np.asarray(ci_hi)

    keep = cnt >= min_count
    return (
        centers[keep],
        acc[keep],
        cnt[keep],
        ci_lo[keep],
        ci_hi[keep],
        edges,
    )


def make_plot(
    centers,
    acc,
    cnt,
    ci_lo,
    ci_hi,
    edges,
    out_path="m1.pdf",
    title=None,
):
    # ===== 全局样式：字体加粗 + 论文友好 =====
    plt.rcParams.update({
        "font.size": 11,
        "font.weight": "bold",

        "axes.titlesize": 13,
        "axes.titleweight": "bold",
        "axes.labelsize": 12,
        "axes.labelweight": "bold",

        "xtick.labelsize": 10,
        "ytick.labelsize": 10,

        "legend.fontsize": 10,
        "legend.frameon": False,

        "figure.dpi": 160,
    })

    fig, ax = plt.subplots(figsize=(7.0, 4.8))

    color_acc = "tab:blue"
    color_ci = "tab:cyan"
    color_hist = "tab:gray"

    # ===== 右轴：count 直方 =====
    ax2 = ax.twinx()
    bar_w = (edges[1] - edges[0]) * 0.85 if len(edges) > 1 else 0.04
    ax2.bar(
        centers,
        cnt,
        width=bar_w,
        alpha=0.25,
        color=color_hist,
        label="Count (per bin)",
    )
    ax2.set_ylabel("Count", fontweight="bold")

    # ===== 左轴：accuracy + CI =====
    ax.plot(
        centers,
        acc,
        marker="o",
        markersize=4,
        linewidth=2.2,
        color=color_acc,
        label="Accuracy",
    )

    ax.fill_between(
        centers,
        ci_lo,
        ci_hi,
        color=color_ci,
        alpha=0.25,
        linewidth=0,
        label="95% CI",
    )

    ax.set_xlabel("Normalized Edit Distance", fontweight="bold")
    ax.set_ylabel("Accuracy", fontweight="bold")
    ax.set_ylim(-0.02, 1.02)

    if title:
        ax.set_title(title, fontweight="bold")

    # ===== 网格 =====
    ax.grid(True, which="major", linestyle="--", linewidth=0.8, alpha=0.35)

    # ===== 黑色边框（关键修改）=====
    for spine in ax.spines.values():
        spine.set_visible(True)
        spine.set_color("black")
        spine.set_linewidth(1.2)

    for spine in ax2.spines.values():
        spine.set_visible(True)
        spine.set_color("black")
        spine.set_linewidth(1.2)

    # tick 也加粗
    ax.tick_params(axis="both", which="both", width=1.2)
    ax2.tick_params(axis="y", which="both", width=1.2)

    # ===== 合并 legend =====
    handles1, labels1 = ax.get_legend_handles_labels()
    handles2, labels2 = ax2.get_legend_handles_labels()
    ax.legend(handles1 + handles2, labels1 + labels2, loc="best")

    fig.tight_layout()
    fig.savefig(out_path, bbox_inches="tight")
    print(f"[OK] Saved figure to: {out_path}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-i", "--input", default="e2e_200_eval.json", help="Path to ref_eval.json")
    ap.add_argument("--bin_width", type=float, default=0.05)
    ap.add_argument("--min_count", type=int, default=10)
    ap.add_argument("--title", default="Accuracy vs Normalized Edit Distance")
    args = ap.parse_args()

    dists, valids = load_flatten(args.input)
    
    if len(dists) == 0:
        raise RuntimeError("No usable data found.")

    centers, acc, cnt, ci_lo, ci_hi, edges = bin_stats(
        dists,
        valids,
        bin_width=args.bin_width,
        min_count=args.min_count,
    )

    make_plot(
        centers,
        acc,
        cnt,
        ci_lo,
        ci_hi,
        edges,
        out_path=args.input.replace(".json", ".pdf"),
    )


if __name__ == "__main__":
    main()