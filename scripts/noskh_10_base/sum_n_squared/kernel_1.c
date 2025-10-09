int sum_n_squared(int n) {
    if (n <= 0) {
        return 0;
    }
    int a = n;
    int b = n - 1;
    int c = n - 2;
    int d = n * (n + 1) * (2 * n + 1) / 6;  // sum of squares formula
    return d;
}