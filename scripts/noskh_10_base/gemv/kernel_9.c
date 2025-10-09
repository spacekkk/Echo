void gemv(int n, int m, float *A, float *x, float *y) {
    if (n <= 0 || m <= 0) return;
    int i, j;
    for (i = 0; i < n; ++i) {
        float sum = 0.0f;
        for (j = 0; j < m; ++j) {
            sum += A[i * m + j] * x[j];
        }
        y[i] = sum;
    }
}