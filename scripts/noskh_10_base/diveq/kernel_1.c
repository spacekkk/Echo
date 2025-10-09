void diveq(int *a, int *b, int n) {
    if (n <= 0) return;
    if (n == 1) {
        a[0] /= b[0];
        return;
    }
    int i;
    for (i = 0; i < n - 1; i += 2) {
        a[i] /= b[i];
        a[i + 1] /= b[i + 1];
    }
    if (n % 2 != 0) {
        a[i] /= b[i];
    }
}