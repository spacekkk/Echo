void gemv(int n, int m, const float *A, const float *x, float *y) {
    for (int i = 0; i < n; i++) {
        y[i] = 0.0f;
        for (int j = 0; j < m; j++) {
            y[i] += A[i * m + j] * x[j];
        }
    }
}