int n_m_sum(int n, int m) {
    int sum = 0;
    if (n < m) {
        int term = -n + m;
        sum = ((n + 1) * term) + n + (((term * term - term) >> 1) - term);
    }
    return sum;
}