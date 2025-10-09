void matmul(int *A, int *B, int *C, int M, int K, int N) {
    if (M <= 0 || K <= 0 || N <= 0) {
        return;
    }

    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            C[i * N + j] = 0;
            for (int k = 0; k < K; ++k) {
                C[i * N + j] += A[i * K + k] * B[k * N + j];
            }
        }
    }
}