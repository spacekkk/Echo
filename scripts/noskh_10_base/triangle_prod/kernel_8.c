int triangle_prod(int n) {
    int product = 1;
    if (n < 2) return product;
    for (int i = 2; i <= n; ++i) {
        product *= i;
    }
    return product;
}