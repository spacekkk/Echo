int n_m_sum(int n, int m) {
    if (n >= m) return 0;
    int range = m - n;
    int sum = (m * (m + 1) - n * (n + 1)) / 2;
    return sum;
}