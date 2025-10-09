void diveq(int *a, const int *b, int n) {
    if (n <= 0) return;
    int num_pairs = n & ~1;
    int i = 0;
    for (; i < num_pairs; i += 2) {
        a[i] /= b[i];
        a[i + 1] /= b[i + 1];
    }
    if (n & 1) {
        a[i] /= b[i];
    }
}