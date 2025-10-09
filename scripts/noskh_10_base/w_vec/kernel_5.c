void w_vec(float *a, float *b, float *c, float scalar, int n) {
    if (n <= 0) return;

    int i = 0;
    if (n >= 8) {
        int end = n & ~7;
        for (; i < end; i += 8) {
            for (int j = 0; j < 8; ++j) {
                c[i + j] = a[i + j] * scalar + b[i + j];
            }
        }
    }

    for (; i < n; ++i) {
        c[i] = a[i] * scalar + b[i];
    }
}