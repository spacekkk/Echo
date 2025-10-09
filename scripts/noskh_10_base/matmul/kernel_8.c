void matmul(int* C, int* A, int* B, int N, int M, int K) {
    if (N <= 0 || K <= 0 || M <= 0) return;

    for (int i = 0; i < N; i++) {
        for (int j = 0; j < K; j++) {
            C[i * K + j] = 0;
            for (int k = 0; k < M; k++) {
                C[i * K + j] += A[i * M + k] * B[k * K + j];
            }
        }
    }
}