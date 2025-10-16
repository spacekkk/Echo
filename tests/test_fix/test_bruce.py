import os
import csv
from tqdm import tqdm
from trusted_lift.decompile import Decompiler

def lift(name, bin_path):
    decompiler = Decompiler()
    decompiler.set_task(name, bin_path)
    return decompiler.apply()[1]

def fix(name, bin_path, log_path):
    decompiler = Decompiler()
    decompiler.set_task(name, bin_path)
    return decompiler.fix(os.path.join(log_path, name))

def gen_pseudo():
    root = os.path.realpath("../../benchmarks/bruce/examples")
    tasks = [d for d in os.listdir(root)
             if os.path.isdir(os.path.join(root, d))]
    for name in tqdm(tasks):
        task_dir = os.path.join(root, name)
        bin_path = os.path.join(task_dir, "ref.o")
        print("Running ghidra for ", bin_path)
        os.system("python3 ../../scripts/run_ghidra.py --bin " + bin_path)


def main():
    root = os.path.realpath("../../benchmarks/bruce/examples")
    tasks = [d for d in os.listdir(root)
             if os.path.isdir(os.path.join(root, d))]
    if not os.path.exists("llm_res"):
        os.system("tar -xzvf llm_res.tar.gz")

    results = []
    for name in tasks:
        task_dir = os.path.join(root, name)
        bin_path = os.path.join(task_dir, "ref.o")
        print(f"\nRunning task: {name}")
        result = lift(name, bin_path)
      # result = fix(name, bin_path, "llm_res")
        results.append({
            "task": name,
            "dist": result
        })
       ## Debug
       #assert 0
    # Save results to CSV
    csv_path = "lift_results.csv"
    with open(csv_path, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=["task", "dist"])
        writer.writeheader()
        writer.writerows(results)

    print(f"\n📄 Results saved to {csv_path}")
    print("=== Summary ===")
    for r in results:
        print(f"{r['task']}: {r['dist']}")


if __name__ == "__main__":
  # gen_pseudo()
    main()
