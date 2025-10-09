void diveq(int *a, const int *b, int n) {
    if (n <= 0) return;
    int i = 0;
    for (; i < n - 1; i += 2) {
        a[i] /= b[i];
        a[i + 1] /= b[i + 1];
    }
    if (n % 2 != 0) {
        a[i] /= b[i];
    }
}