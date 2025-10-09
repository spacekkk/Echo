void matmul_sca(int *C, const int *A, const int *B, int n, int m, int scaler) {
    if (n <= 0 || m <= 0) return;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < m; j++) {
            int idx = i * m + j;
            C[idx] = scaler * A[idx] * B[idx];
        }
    }
}