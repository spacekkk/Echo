int triangle_prod(int n) {
    int prod = 1;
    int i = 1;
    if (n < 2) {
        return 1;
    }
    for (; i <= n; i++) {
        prod *= i;
    }
    return prod;
}