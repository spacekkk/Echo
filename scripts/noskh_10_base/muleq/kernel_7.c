void muleq(int *a, const int *b, long n) {
    if (n <= 0) return;

    long i = 0;
    while (n >= 8) {
        for (long j = 0; j < 8; ++j) {
            a[i + j] *= b[i + j];
        }
        n -= 8;
        i += 8;
    }

    while (n >= 4) {
        for (long j = 0; j < 4; ++j) {
            a[i + j] *= b[i + j];
        }
        n -= 4;
        i += 4;
    }

    if (n > 0) {
        for (long j = 0; j < n; ++j) {
            a[i + j] *= b[i + j];
        }
    }
}