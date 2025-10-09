void vadd(int *a, int *b, int *c, int n) {
    int i;
    if (n <= 0) return;
    for (i = 0; i < n; i++) {
        c[i] = a[i] + b[i];
    }
}