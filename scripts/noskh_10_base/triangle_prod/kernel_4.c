unsigned long long triangle_prod(unsigned int n) {
    unsigned long long product = 1;
    if (n < 2) {
        return product;
    }

    unsigned int i;
    for (i = 1; i <= n; ++i) {
        product *= i;
    }

    return product;
}