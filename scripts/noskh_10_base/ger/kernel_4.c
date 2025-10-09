void ger(int n, int m, float *a, float *b, float *c) {
    if (n <= 0 || m <= 0) return;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < m; j++) {
            c[i * m + j] += a[i] * b[j];
        }
    }
}