void gemv(int n, int m, float *mat, float *vec, float *result) {
    if (n <= 0 || m <= 0) return;

    int aligned_m = m & ~3;
    int remaining_m = m & 3;

    for (int i = 0; i < n; ++i) {
        float sum = 0.0f;
        for (int j = 0; j < aligned_m; j += 4) {
            sum += mat[i * m + j] * vec[j] +
                   mat[i * m + j + 1] * vec[j + 1] +
                   mat[i * m + j + 2] * vec[j + 2] +
                   mat[i * m + j + 3] * vec[j + 3];
        }
        for (int j = aligned_m; j < m; ++j) {
            sum += mat[i * m + j] * vec[j];
        }
        result[i] = sum;
    }
}