void matmul(int *A, int *B, int *C, int M, int N, int K) {
    if (M <= 0 || N <= 0 || K <= 0) return;

    for (int i = 0; i < M; i++) {
        for (int j = 0; j < N; j++) {
            int sum = 0;
            for (int k = 0; k < K; k++) {
                sum += A[i*K + k] * B[k*N + j];
            }
            C[i*N + j] = sum;
        }
    }
}