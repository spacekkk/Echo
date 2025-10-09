int n_m_sum(int n, int m) {
    int result = 0;
    if (n < m) {
        int diff = m - n;
        result = (n + 1) * diff + n;
        result += ((diff * (m - n - 1)) / 2);
    }
    return result;
}