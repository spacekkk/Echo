void subeq(int *dest, const int *src, int n) {
    if (n <= 0) return;
    int i = 0;
    if (n < 8 || dest + n <= src || src + n <= dest) {
        for (; i < n; i++) {
            dest[i] -= src[i];
        }
    } else {
        int unaligned = (int)((unsigned long)dest % 4);
        for (; i < unaligned; i++) {
            dest[i] -= src[i];
        }
        for (; i <= n - 4; i += 4) {
            dest[i] -= src[i];
            dest[i + 1] -= src[i + 1];
            dest[i + 2] -= src[i + 2];
            dest[i + 3] -= src[i + 3];
        }
        for (; i < n; i++) {
            dest[i] -= src[i];
        }
    }
}