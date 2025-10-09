void gemv(int n, int m, const float *matrix, const float *vector, float *result) {
    if (n <= 0 || m <= 0) return;
    int n_unrolled = n & ~3;
    int i = 0;
    while (i < m) {
        float sum = 0.0f;
        int j;
        for (j = 0; j < n_unrolled; j += 4) {
            sum += matrix[j + 0 + i * n] * vector[j + 0];
            sum += matrix[j + 1 + i * n] * vector[j + 1];
            sum += matrix[j + 2 + i * n] * vector[j + 2];
            sum += matrix[j + 3 + i * n] * vector[j + 3];
        }
        for (; j < n; ++j) {
            sum += matrix[j + i * n] * vector[j];
        }
        result[i] = sum;
        ++i;
    }
}