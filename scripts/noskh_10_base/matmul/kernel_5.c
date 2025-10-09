void matmul(const int *A, const int *B, int *C, int N, int M, int K) {
    if (N <= 0 || M <= 0) return;

    int i, j, k;
    for (i = 0; i < N; i++) {
        for (j = 0; j < M; j++) {
            int sum = 0;
            for (k = 0; k < K; k++) {
                sum += A[i*K + k] * B[k*M + j];
            }
            C[i*M + j] = sum;
        }
    }
}