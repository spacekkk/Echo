void vadd(int *a, int *b, int *c, int n) {
    if (n <= 0) return;

    int i = 0;
    if (n < 8) {
        for (; i < n; i++) {
            c[i] = a[i] + b[i];
        }
        return;
    }

    int loopUnrollLimit = n / 8 * 8;

    for (; i < loopUnrollLimit; i += 8) {
        c[i] = a[i] + b[i];
        c[i + 1] = a[i + 1] + b[i + 1];
        c[i + 2] = a[i + 2] + b[i + 2];
        c[i + 3] = a[i + 3] + b[i + 3];
        c[i + 4] = a[i + 4] + b[i + 4];
        c[i + 5] = a[i + 5] + b[i + 5];
        c[i + 6] = a[i + 6] + b[i + 6];
        c[i + 7] = a[i + 7] + b[i + 7];
    }

    for (; i < n; i++) {
        c[i] = a[i] + b[i];
    }
}