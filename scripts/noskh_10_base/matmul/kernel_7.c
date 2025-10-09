void matmul(float *C, float *A, float *B, int N, int K, int M) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < M; j++) {
            C[i * M + j] = 0.0;
            for (int k = 0; k < K; k++) {
                C[i * M + j] += A[i * K + k] * B[k * M + j];
            }
        }
    }
}