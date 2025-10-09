int sum_n_squared(int n) {
    if (n <= 0)
        return 0;
    // (n * (n + 1) * (2n + 1)) / 6
    return n * (n + 1) * (2 * n + 1) / 6;
}