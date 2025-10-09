int n_m_prod(int n, int m) {
    int product = 1;
    if (m <= n) {
        for (int i = n; i < m; i++) {
            product *= i;
        }
        return product;
    }
    
    return 1;
}