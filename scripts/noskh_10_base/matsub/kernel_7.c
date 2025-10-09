void matsub(int *a, int *b, int *c, int N, int M) {
    if (N <= 0 || M <= 0) return;

    for (int j = 0; j < M; j++) {
        for (int i = 0; i < N - 1; i += 2) {
            int idx = i + j * N;
            a[idx] = b[idx] - c[idx];
            a[idx + 1] = b[idx + 1] - c[idx + 1];
        }
        if (N % 2 != 0) {
            int idx = (N - 1) + j * N;
            a[idx] = b[idx] - c[idx];
        }
    }
}