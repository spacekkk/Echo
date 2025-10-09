void ger(int n, int m, float *A, float *x, float *y) {
    if (n <= 0 || m <= 0) return;

    for (int i = 0; i < n; i++) {
        float temp = x[i];
        for (int j = 0; j < m; j++) {
            A[i * m + j] += temp * y[j];
        }
    }
}