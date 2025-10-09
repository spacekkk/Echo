void vsub(int *a, int *b, int *c, int n) {
    if (n <= 0) return;

    int i = 0;
    int unrolled_end = n & ~3;
    for (; i < unrolled_end; i += 4) {
        c[i] = a[i] - b[i];
        c[i + 1] = a[i + 1] - b[i + 1];
        c[i + 2] = a[i + 2] - b[i + 2];
        c[i + 3] = a[i + 3] - b[i + 3];
    }

    for (; i < n; ++i) {
        c[i] = a[i] - b[i];
    }
}