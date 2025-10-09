int n_m_sum(int n, int m) {
    int sum = 0;
    if (n < m) {
        int diff = m - n;
        sum = (n + 1) * diff;
        int temp = (diff * (diff - 1)) / 2;
        sum += temp + n;
    }
    return sum;
}