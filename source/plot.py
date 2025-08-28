import csv
import matplotlib.pyplot as plt
import numpy as np

def plot_edit_distance_per_round(file_path):
    task_names = []
    round_data = []
    round_mean = []

    # Read and parse the CSV
    with open(file_path, newline='') as csvfile:
        reader = csv.reader(csvfile, delimiter=';')
        for row in reader:
            if not row: continue
            task_names.append(row[0][:20])
            values = list(map(float, row[1:]))
            if not round_data:
                round_data = [[] for _ in range(len(values))]
            for i, v in enumerate(values):
                round_data[i].append(v)

    # Plot
    plt.figure(figsize=(12, 8))
    x = np.arange(len(task_names))

    for i, round_vals in enumerate(round_data):
        plt.plot(
            x,
            round_vals,
            marker='o',
            label=f'Round {i}'
        )
        round_mean.append(sum(round_vals) / len(round_vals))

    print(round_mean)
    plt.xticks(x, task_names, rotation=90, fontsize=8)
    plt.xlabel("Task Name")
    plt.ylabel("Edit Distance")
    plt.title("Edit Distance per Task across Rounds")
    plt.legend()
    plt.grid(True, linestyle='--', alpha=0.4)
    plt.tight_layout()
    plt.savefig("dist.png")
    plt.show()

# Run the function
plot_edit_distance_per_round("distances.csv")
