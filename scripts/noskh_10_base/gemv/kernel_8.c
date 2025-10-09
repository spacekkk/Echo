void gemv(float *y, const float *A, const float *x, int n, int m) {
    if (n <= 0 || m <= 0) return;
    int n_unroll = m / 4;
    int m_remain = m % 4;
    int i = 0;
    for (i = 0; i < n; ++i) {
        float sum = 0.0;
        int j;
        for (j = 0; j < n_unroll * 4; j += 4) {
            sum += A[i * m + j] * x[j];
            sum += A[i * m + j + 1] * x[j + 1];
            sum += A[i * m + j + 2] * x[j + 2];
            sum += A[i * m + j + 3] * x[j + 3];
        }
        for (j = n_unroll * 4; j < m; ++j) {
            sum += A[i * m + j] * x[j];
        }
        y[i] = sum;
    }
}