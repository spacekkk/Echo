void matmul(int *A, int *B, int *C, int n, int m, int p) {
    if (n <= 0 || m <= 0 || p <= 0) return;

    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < p; ++j) {
            int sum = 0;
            for (int k = 0; k < m; ++k) {
                sum += A[i * m + k] * B[k * p + j];
            }
            C[i * p + j] = sum;
        }
    }
}