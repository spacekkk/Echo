import matplotlib
import matplotlib.pyplot as plt
import os
import json
from tqdm import tqdm

# ----------------------------
# 指标计算函数
# ----------------------------
def calc_metric_k(infos, k: int):
    dists = []
    matches = []
    for info in infos:
        task_name = info["task_name"]
        records = [x for x in info["records"] if x[0] < k]
        best_dist = 1
        for tup in records:
            dist = tup[-1]
            if dist < best_dist:
                best_dist = dist
        dists.append(best_dist)
        if best_dist == 0:
            matches.append(task_name)
    return len(matches) / len(infos), sum(dists) / len(infos)

# ----------------------------
# 读取 JSON 文件
# ----------------------------
def load_jsonl(path):
    with open(path, "r") as f:
        return json.load(f)

# ----------------------------
# 主函数
# ----------------------------
def main():
    # 路径配置
    sft_path = "sft/records.json"
    rl_path = "rl/records.json"

    assert os.path.exists(sft_path), f"File not found: {sft_path}"
    assert os.path.exists(rl_path), f"File not found: {rl_path}"

    infos_sft = load_jsonl(sft_path)
    infos_rl = load_jsonl(rl_path)

    # m 的取值范围（原来的 k）
    m_values = list(range(1, 200))
    match_sft, dist_sft = [], []
    match_rl, dist_rl = [], []

    # 逐个 m 计算
    for m in tqdm(m_values):
        m_s, d_s = calc_metric_k(infos_sft, m)
        m_r, d_r = calc_metric_k(infos_rl, m)
        match_sft.append(m_s)
        dist_sft.append(d_s)
        match_rl.append(m_r)
        dist_rl.append(d_r)

    # ----------------------------
    # 绘图部分
    # ----------------------------
    plt.figure(figsize=(10, 5))

    font_config = {
        "fontsize": 14
    }

    # 子图 1: Match Rate
    plt.subplot(1, 2, 1)
    plt.plot(m_values, match_sft, label='SFT', marker='o', markersize=4)
    plt.plot(m_values, match_rl, label='RL', marker='s', markersize=4)
    plt.xlabel('m', **font_config)
    plt.ylabel('Match Rate', **font_config)
    plt.title('Match Rate vs m', **font_config)
    plt.grid(True)
    plt.legend(fontsize=12)

    # 子图 2: Dist
    plt.subplot(1, 2, 2)
    plt.plot(m_values, dist_sft, label='SFT', marker='o', markersize=4)
    plt.plot(m_values, dist_rl, label='RL', marker='s', markersize=4)
    plt.xlabel('m', **font_config)
    plt.ylabel('Distance', **font_config)
    plt.title('Distance vs m', **font_config)
    plt.grid(True)
    plt.legend(fontsize=12)

    # 保存 PDF
    plt.tight_layout()
    output_path = "match_dist_vs_k.pdf"
    plt.savefig(output_path)
    print(f"图像已保存至 {output_path}")

if __name__ == "__main__":
    main()