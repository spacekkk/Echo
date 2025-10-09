unsigned long long prod_n_squared(int n) {
    if (n < 2) return 1;
    unsigned long long result = 1;
    for (int i = 1; i <= n - 1; ++i) {
        result *= i * i;
    }
    return result;
}