long n_m_prod(int n, int m) {
    long product = 1;
    for (int i = n; i < m; i++) {
        product *= i;
    }
    return product;
}