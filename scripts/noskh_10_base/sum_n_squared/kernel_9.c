int sum_n_squared(int n) {
    if (n <= 0) {
        return 0;
    }

    int n1 = n + 1;
    int n2 = n - 1;
    int n3 = n - 2;

    long long term1 = ((long long)n * n1 * n2) / 6;
    int term2 = (n * (n + 1)) / 2;
    int term3 = (n * (2 * n + 1)) / 3;

    return term1 + term2 + term3;
}