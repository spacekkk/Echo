void muleq(int *a, int *b, int n) {
    if (n <= 0) return;

    int i;
    for (i = 0; i < n; i++) {
        a[i] *= b[i];
    }
}