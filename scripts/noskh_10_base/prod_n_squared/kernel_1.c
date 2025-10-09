unsigned long long prod_n_squared(int n) {
    unsigned long long product = 1;
    if (n < 2) return 1;
    for (int i = 1; i <= n; ++i) {
        product *= i * i;
    }
    return product;
}