void vmul(const int *a, const int *b, int *c, int n) {
    if (n <= 0) return;

    int i = 0;
    int loop_count = n / 8;
    int remaining = n % 8;

    for (int j = 0; j < loop_count; ++j) {
        for (int k = 0; k < 8; ++k) {
            c[i] = a[i] * b[i];
            ++i;
        }
    }

    for (int j = 0; j < remaining; ++j) {
        c[i] = a[i] * b[i];
        ++i;
    }
}