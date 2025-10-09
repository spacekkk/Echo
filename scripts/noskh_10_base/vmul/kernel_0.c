void vmul(int *a, int *b, int *c, int n) {
    if (n <= 0) return;

    int i = 0;

    while (i < n) {
        if (i <= n - 16) {
            for (int j = 0; j < 16; j++) {
                c[i + j] = a[i + j] * b[i + j];
            }
            i += 16;
        } else if (i <= n - 4) {
            for (int j = 0; j < 4; j++) {
                c[i + j] = a[i + j] * b[i + j];
            }
            i += 4;
        } else {
            c[i] = a[i] * b[i];
            i++;
        }
    }
}