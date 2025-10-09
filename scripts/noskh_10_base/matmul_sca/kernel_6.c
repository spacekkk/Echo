void matmul_sca(int *out, int *matA, int *matB, int scalar, int N, int M) {
    if (N <= 0 || M <= 0) return;
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < M; j++) {
            out[i * M + j] = (matA[i * M + j] * scalar) + matB[i * M + j];
        }
    }
}