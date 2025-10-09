unsigned long long prod_n_squared(unsigned int n) {
    unsigned long long result = 1;
    if (n < 2) return result;
    unsigned int limit = n - 1;
    unsigned int prod = 1;
    for (unsigned int i = 1; i <= limit; ++i) {
        prod *= i * i;
    }
    return prod;
}