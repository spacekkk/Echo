int count_odds(int *arr, int n) {
    int count = 0;
    if (n <= 0) return count;

    int i = 0;
    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            count += arr[i + j] & 1;
        }
    }
    for (; i < n; ++i) {
        count += arr[i] & 1;
    }
    return count;
}