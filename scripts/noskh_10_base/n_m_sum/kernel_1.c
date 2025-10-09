int n_m_sum(int n, int m) {
    int result = 0;
    if (n < m) {
        int diff = ~n + m;
        result = (n + 1) * diff;
        int temp = m - n;
        temp = (temp - 2) * diff / 2;
        result += n + temp;
    }
    return result;
}