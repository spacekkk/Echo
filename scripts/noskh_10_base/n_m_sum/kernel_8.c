int n_m_sum(int n, int m) {
    int sum = 0;
    if (n < m) {
        int diff = m - n;
        sum = (n + 1) * diff + ((diff * (diff - 1)) / 2);
    }
    return sum;
}