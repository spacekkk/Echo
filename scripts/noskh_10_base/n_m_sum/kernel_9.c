int n_m_sum(int n, int m) {
    if (n >= m) return 0;
    int range = m - n;
    int sum = (m * (range + 1)) + (range * (range - 1) / 2);
    return sum;
}