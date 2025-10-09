int prod_sq_elts(int *arr, int n) {
    if (n <= 0) return 1;

    long long prod = 1;
    int i = 0;

    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; j++) {
            prod *= (long long)arr[i + j] * arr[i + j];
        }
    }

    for (; i < n; i++) {
        prod *= (long long)arr[i] * arr[i];
    }

    return (int)prod;
}