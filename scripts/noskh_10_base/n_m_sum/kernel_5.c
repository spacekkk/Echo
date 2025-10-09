int n_m_sum(int n, int m) {
    if (m >= n)
        return 0;
    int diff = n - m;
    int ecx = ~n + m;
    int eax = (n + 1) * ecx;
    int esi = (diff - 2) * ecx;
    esi >>= 1;
    eax = eax + n + esi;
    return eax;
}