int n_m_prod(int n, int m) {
    int result = 1;
    if (n >= m) return result;

    for (int i = n; i < m; ++i) {
        result *= i;
    }

    return result;
}