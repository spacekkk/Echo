unsigned int triangle_prod(unsigned int n) {
    unsigned int result = 1;
    if (n < 2) {
        return 1;
    }
    for (unsigned int i = 1; i <= n; ++i) {
        for (unsigned int j = 1; j <= i; ++j) {
            result *= j;
        }
    }
    return result;
}