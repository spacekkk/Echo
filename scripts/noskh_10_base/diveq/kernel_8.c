void diveq(int *dest, int *src, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i < n - 1; i += 2) {
        dest[i] /= src[i];
        dest[i + 1] /= src[i + 1];
    }
    if (n % 2 != 0) {
        dest[i] /= src[i];
    }
}