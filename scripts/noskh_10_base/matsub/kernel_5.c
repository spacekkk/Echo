void matsub(int *a, int *b, int n, int m) {
    if (n <= 0 || m <= 0) return;

    int i, j;
    for (i = 0; i < n; ++i) {
        for (j = 0; j < m; ++j) {
            a[i * m + j] -= b[i * m + j];
        }
    }
}