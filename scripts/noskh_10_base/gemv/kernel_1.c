void gemv(int n, int m, const float* A, const float* x, float* y) {
    if (n <= 0 || m <= 0) return;
    int unroll_count = m & ~3;
    int remainder = m & 3;
    for (int i = 0; i < n; ++i) {
        float temp = 0.0f;
        const float* a_row = A + i * m;
        for (int j = 0; j < unroll_count; j += 4) {
            temp += a_row[j] * x[j];
            temp += a_row[j + 1] * x[j + 1];
            temp += a_row[j + 2] * x[j + 2];
            temp += a_row[j + 3] * x[j + 3];
        }
        for (int j = unroll_count; j < m; ++j) {
            temp += a_row[j] * x[j];
        }
        y[i] = temp;
    }
}