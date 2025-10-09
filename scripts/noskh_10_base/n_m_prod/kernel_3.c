unsigned int n_m_prod(unsigned int n, unsigned int m) {
    unsigned int prod = 1;
    while (n < m) {
        prod *= n;
        n++;
    }
    return prod;
}