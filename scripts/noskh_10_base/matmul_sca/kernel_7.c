void matmul_sca(int *A, int *B, int *C, int N, int M, int scalar) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < M; j++) {
            C[i * M + j] = A[i * M + j] * scalar;
        }
    }
}