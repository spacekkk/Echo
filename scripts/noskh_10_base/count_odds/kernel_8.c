int count_odds(const int *arr, int n) {
    if (n <= 0) return 0;

    int count = 0;
    int up_to_8 = n & -8;

    for (int i = 0; i < up_to_8; i += 8) {
        for (int j = i; j < i + 8; j++) {
            if (arr[j] % 2 != 0) {
                count++;
            }
        }
    }

    for (int i = up_to_8; i < n; i++) {
        if (arr[i] % 2 != 0) {
            count++;
        }
    }

    return count;
}