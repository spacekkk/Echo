void matmul_sca(int *A, int *B, int *C, int N, int M, int P, int scalar) {
    if (P <= 0 || N <= 0) return;

    int i, j, k;
    for (i = 0; i < N; ++i) {
        for (j = 0; j < P; ++j) {
            int sum = 0;
            for (k = 0; k < M; ++k) {
                sum += B[i * M + k] * A[k * P + j];
            }
            C[i * P + j] = sum * scalar;
        }
    }
}