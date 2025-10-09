void muleq(int *a, const int *b, size_t n) {
    size_t i = 0;
    if (n <= 0) return;

    if (n >= 8) {
        size_t limit = ((size_t)a + n * 4 <= (size_t)b || (size_t)b + n * 4 <= (size_t)a) ? n & ~7 : n;
        for (i = 0; i < limit; i += 8) {
            a[i] *= b[i];
            a[i + 1] *= b[i + 1];
            a[i + 2] *= b[i + 2];
            a[i + 3] *= b[i + 3];
            a[i + 4] *= b[i + 4];
            a[i + 5] *= b[i + 5];
            a[i + 6] *= b[i + 6];
            a[i + 7] *= b[i + 7];
        }
    }

    while (i < n) {
        a[i] *= b[i];
        i++;
    }
}