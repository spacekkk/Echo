import csv

def main():
    path = "lift_results.csv"  # or your actual file path
    total = 0
    zero_count = 0

    with open(path, newline='', encoding='utf-8') as f:
        reader = csv.reader(f)
        for row in reader:
            # skip empty lines
            if not row or len(row) < 2:
                continue

            try:
                value = float(row[1])
            except ValueError:
                continue  # skip header or invalid row

            total += 1
            if value == 0.0:
                zero_count += 1

    if total == 0:
        print("No valid data found.")
        return

    ratio = zero_count / total
    print(f"📄 Total entries: {total}")
    print(f"⭕ Zero entries: {zero_count}")
    print(f"📊 Zero ratio: {ratio:.4f}")

if __name__ == "__main__":
    main()
