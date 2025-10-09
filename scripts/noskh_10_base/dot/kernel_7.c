int dot(int *a, int *b, int n) {
    if (n <= 0) return 0;

    int sum = 0;
    int i = 0;

    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            sum += a[i + j] * b[i + j];
        }
    }

    for (; i < n; ++i) {
        sum += a[i] * b[i];
    }

    return sum;
}