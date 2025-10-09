unsigned int n_m_prod(unsigned int n, unsigned int m) {
    unsigned int prod = 1;
    if (n > m) return prod;
    for (unsigned int i = n; i <= m; ++i) {
        prod *= i;
    }
    return prod;
}