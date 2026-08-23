import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import Patch

# ============================================================
# Data
# ============================================================

methods = [
    'Codex',
    'LLM',
    'LLM + Config Synth',
    'LLM + Config Synth + Phase-3',
    'Ours w/o Phase-3',
    'Ours'
]

match_rate = [
    4.80,
    8.10,
    11.30,
    17.70,
    29.00,
    35.50
]

edit_distance = [
    0.683,
    0.420,
    0.346,
    0.290,
    0.241,
    0.186
]

x = np.arange(len(methods))


# ============================================================
# Style
# ============================================================

plt.rcParams.update({
    'font.size': 17,
    'font.weight': 'bold',

    'axes.labelsize': 19,
    'axes.labelweight': 'bold',
    'axes.linewidth': 1.2,

    'xtick.labelsize': 16,
    'ytick.labelsize': 16,

    'legend.fontsize': 15,

    'pdf.fonttype': 42,
    'ps.fonttype': 42,
})


# ============================================================
# Figure
# ============================================================

fig, ax1 = plt.subplots(figsize=(7.8, 7.8))


# ============================================================
# Colors
# ============================================================

bar_colors = [
    '#F2F6FA',
    '#E8F1FA',
    '#C8DFF2',
    '#9EC5E5',
    '#659FD0',
    '#2F75B5'
]


# ============================================================
# Match Rate bars
# ============================================================

bars = ax1.bar(
    x,
    match_rate,
    width=0.68,
    color=bar_colors,
    edgecolor='#333333',
    linewidth=1.0,
    zorder=2
)

ax1.set_xlabel(
    'Methods',
    fontweight='bold'
)

ax1.set_ylabel(
    'Match Rate (%)',
    fontweight='bold'
)

ax1.set_ylim(0, 100)

ax1.set_yticks([
    0,
    20,
    40,
    60,
    80,
    100
])

ax1.set_xticks(x)
ax1.set_xticklabels([''] * len(methods))

for label in ax1.get_yticklabels():
    label.set_fontweight('bold')


# ============================================================
# Match Rate labels
# ============================================================

for bar, value in zip(bars, match_rate):
    ax1.text(
        bar.get_x() + bar.get_width() / 2,
        value + 1.5,
        f'{value:.2f}%',
        ha='center',
        va='bottom',
        fontsize=15,
        fontweight='bold',
        color='black',
        zorder=6
    )


# ============================================================
# Edit Distance line
# ============================================================

ax2 = ax1.twinx()

line_color = '#C94C4C'

ax2.plot(
    x,
    edit_distance,
    color=line_color,
    linewidth=2.8,
    marker='o',
    markersize=8,
    markerfacecolor='white',
    markeredgecolor=line_color,
    markeredgewidth=2.2,
    zorder=5
)

ax2.set_ylabel(
    'Edit Distance',
    fontweight='bold'
)

ax2.set_ylim(0, 1)

ax2.set_yticks([
    0.0,
    0.2,
    0.4,
    0.6,
    0.8,
    1.0
])

for label in ax2.get_yticklabels():
    label.set_fontweight('bold')


# ============================================================
# Edit Distance labels
# ============================================================

offsets = [
    (0, 3),
    (0, 3),
    (0, 3),
    (0, 3),
    (0, 3),
    (0, 3)
]

for xi, value, offset in zip(
    x,
    edit_distance,
    offsets
):
    ax2.annotate(
        f'{value:.3f}',
        xy=(xi, value),
        xytext=offset,
        textcoords='offset points',
        ha='center',
        va='bottom',
        fontsize=15,
        fontweight='bold',
        color='black',
        zorder=10
    )


# ============================================================
# Grid
# ============================================================

ax1.grid(
    axis='y',
    alpha=0.22,
    zorder=0
)

ax1.set_axisbelow(True)


# ============================================================
# Borders
# ============================================================

for spine in [
    'top',
    'bottom',
    'left',
    'right'
]:
    ax1.spines[spine].set_visible(True)
    ax1.spines[spine].set_linewidth(1.2)

ax2.spines['top'].set_visible(False)
ax2.spines['right'].set_visible(True)
ax2.spines['right'].set_linewidth(1.2)


# ============================================================
# Ticks
# ============================================================

ax1.tick_params(
    axis='x',
    direction='in',
    length=5,
    width=1.1
)

ax1.tick_params(
    axis='y',
    direction='out',
    length=5,
    width=1.1
)

ax2.tick_params(
    axis='y',
    direction='out',
    length=5,
    width=1.1
)


# ============================================================
# Legend
# ============================================================

legend_handles = [
    Patch(
        facecolor=color,
        edgecolor='#333333',
        linewidth=0.9,
        label=name
    )
    for color, name in zip(
        bar_colors,
        methods
    )
]

legend = ax1.legend(
    handles=legend_handles,
    loc='upper right',
    bbox_to_anchor=(0.98, 0.98),
    ncol=1,
    frameon=False,
    handlelength=1.0,
    handletextpad=0.45,
    labelspacing=0.35,
    borderaxespad=0.0
)

for text in legend.get_texts():
    text.set_fontweight('bold')


# ============================================================
# Horizontal range
# ============================================================

ax1.set_xlim(
    -0.60,
    len(methods) - 0.40
)


# ============================================================
# Layout
# ============================================================

fig.subplots_adjust(
    left=0.12,
    right=0.86,
    bottom=0.10,
    top=0.97
)


# ============================================================
# Save
# ============================================================

fig.savefig(
    'mirai_comparison.pdf',
    format='pdf'
)

plt.close(fig)