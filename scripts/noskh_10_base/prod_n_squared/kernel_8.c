int prod_n_squared(int n) {
    if (n < 2) return 1;
    int prod = 1;
    for (int i = 1; i <= n; i++) {
        prod *= i * i;
    }
    return prod;
}