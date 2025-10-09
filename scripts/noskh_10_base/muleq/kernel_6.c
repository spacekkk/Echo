void muleq(int *a, const int *b, long n) {
    if (n <= 0) return;

    if (n >= 8) {
        long i;
        for (i = 0; i <= n - 8; i += 8) {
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
    } else {
        for (long i = 0; i < n; ++i) {
            a[i] *= b[i];
        }
    }
}