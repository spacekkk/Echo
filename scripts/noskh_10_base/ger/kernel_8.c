void ger(int n, int m, float *A, float *B, float *C) {
    if (n <= 0 || m <= 0) return;

    int i, j;
    for (i = 0; i < n; i++) {
        for (j = 0; j < m; j++) {
            C[i * m + j] += A[i] * B[j];
        }
    }
}