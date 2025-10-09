void gemv(int n, int m, float *A, float *x, float *y) {
    if (n <= 0 || m <= 0) return;

    int i, j;
    int vec_offset = (m / 4) * 4;
    for (i = 0; i < n; ++i) {
        float sum = 0.0f;
        for (j = 0; j < vec_offset; j += 4) {
            sum += A[i * m + j] * x[j];
            sum += A[i * m + j + 1] * x[j + 1];
            sum += A[i * m + j + 2] * x[j + 2];
            sum += A[i * m + j + 3] * x[j + 3];
        }
        for (; j < m; ++j) {
            sum += A[i * m + j] * x[j];
        }
        y[i] = sum;
    }
}