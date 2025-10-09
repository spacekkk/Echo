int n_m_sum(int n, int m) {
    if (n >= m) return 0;
    int diff = m - n;
    int sum = (n + 1) * diff;
    int diff2 = (m - n - 2) * diff / 2;
    return sum + n + diff2;
}