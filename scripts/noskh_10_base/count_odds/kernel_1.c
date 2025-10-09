int count_odds(const int *arr, int n) {
    int count = 0;
    if (n <= 0) return count;

    int i = 0;
    while (i <= n - 8) {
        for (int j = 0; j < 8; j++) {
            if (arr[i + j] % 2 != 0) {
                count++;
            }
        }
        i += 8;
    }

    for (; i < n; i++) {
        if (arr[i] % 2 != 0) {
            count++;
        }
    }

    return count;
}