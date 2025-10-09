int n_m_prod(int n, int m) {
    int product = 1;
    int diff = m - n;

    if (diff <= 0) return 1;

    if (diff < 8) {
        while (n < m) {
            product *= n;
            n += 1;
        }
        return product;
    }

    int limit = m - (diff & 0x7);
    int i;
    for (i = n; i < limit; i += 8) {
        product *= i * (i + 1) * (i + 2) * (i + 3) * (i + 4) * (i + 5) * (i + 6) * (i + 7);
    }

    for (; i < m; ++i) {
        product *= i;
    }

    return product;
}