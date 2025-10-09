unsigned long long triangle_prod(int n) {
    if (n < 2) {
        return 1;
    }
    unsigned long long prod = 1;
    for (int i = 2; i <= n; i++) {
        prod *= i;
    }
    return prod;
}