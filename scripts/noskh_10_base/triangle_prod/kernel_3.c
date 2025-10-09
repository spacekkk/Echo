unsigned int triangle_prod(unsigned int n) {
    if (n < 2) return 1;
    unsigned int product = 1;
    for (unsigned int i = 1; i <= n; ++i) {
        for (unsigned int j = 1; j <= i; ++j) {
            product *= j;
        }
    }
    return product;
}