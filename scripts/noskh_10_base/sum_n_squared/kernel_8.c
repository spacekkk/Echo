int sum_n_squared(int n) {
    if (n <= 0) {
        return 0;
    }
    int n_square = n * n;
    int n_minus_1 = n - 1;
    int n_minus_2 = n - 2;
    int n_minus_3 = n - 3;
    int n_minus_1_square = n_minus_1 * n_minus_1;
    int result = (n * (n + 1) * (2 * n + 1) / 6) + (n_minus_1 * n_minus_2) / 2 + (1431655766 * n_minus_3) / 2;
    return result;
}