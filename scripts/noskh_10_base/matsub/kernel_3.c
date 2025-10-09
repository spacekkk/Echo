void matsub(int *A, int *B, int n, int p) {
    if (n <= 0 || p <= 0) return;

    int r;
    for (r = 0; r < p; r++) {
        int i;
        for (i = 0; i + 8 <= n; i += 8) {
            A[r * n + i] = B[r * n + i] - A[r * n + i];
            A[r * n + i + 1] = B[r * n + i + 1] - A[r * n + i + 1];
            A[r * n + i + 2] = B[r * n + i + 2] - A[r * n + i + 2];
            A[r * n + i + 3] = B[r * n + i + 3] - A[r * n + i + 3];
            A[r * n + i + 4] = B[r * n + i + 4] - A[r * n + i + 4];
            A[r * n + i + 5] = B[r * n + i + 5] - A[r * n + i + 5];
            A[r * n + i + 6] = B[r * n + i + 6] - A[r * n + i + 6];
            A[r * n + i + 7] = B[r * n + i + 7] - A[r * n + i + 7];
        }
        
        for (; i < n; i++) {
            A[r * n + i] = B[r * n + i] - A[r * n + i];
        }
    }
}