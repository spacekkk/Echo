void matmul_sca(int *C, const int *A, const int *B, int M, int N, int K, int scalar) {
    if (M <= 0 || K <= 0) return;
    for (int i = 0; i < M; i++) {
        for (int j = 0; j < K; j++) {
            int sum = 0;
            for (int k = 0; k < N; k++) {
                sum += A[i * N + k] * B[k * K + j];
            }
            C[i * K + j] = sum * scalar;
        }
    }
}