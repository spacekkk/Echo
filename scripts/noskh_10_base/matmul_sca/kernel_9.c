void matmul_sca(int *A, int *B, int *C, int n, int m, int scalar) {
    if (n <= 0 || m <= 0) return;
    
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < m; j++) {
            C[i * m + j] = A[i * m + j] * scalar;
        }
    }
}