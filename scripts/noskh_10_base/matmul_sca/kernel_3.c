void matmul_sca(float *C, const float *A, const float *B, int N, int M, int scale) {
    if (M <= 0 || N <= 0) return;

    for (int i = 0; i < M; i++) {
        for (int j = 0; j < N; j++) {
            C[i * N + j] = A[i * N + j] * scale;
        }
    }
}