void muleq(int *a, int *b, int n) {
    if (n <= 0) return;

    int i = 0;
    for (; i < (n & ~7); i += 8) {
        a[i] *= b[i];
        a[i + 1] *= b[i + 1];
        a[i + 2] *= b[i + 2];
        a[i + 3] *= b[i + 3];
        a[i + 4] *= b[i + 4];
        a[i + 5] *= b[i + 5];
        a[i + 6] *= b[i + 6];
        a[i + 7] *= b[i + 7];
    }
    for (; i < n; ++i) {
        a[i] *= b[i];
    }
}