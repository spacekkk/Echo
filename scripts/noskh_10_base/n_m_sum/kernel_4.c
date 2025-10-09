int n_m_sum(int n, int m) {
    int result = 0;
    if (n < m) {
        int temp = ~n + m;
        result = (n + 1) * temp;
        int diff = m - n - 2;
        long long product = (long long)temp * diff;
        result += ((int)(product >> 1)) + n;
    }
    return result;
}