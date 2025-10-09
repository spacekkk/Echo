void evens(int *src, int *dest, int n) {
    if (n <= 0) return;
    int out_index = 0;
    for (int i = 0; i < n; i += 2) {
        if ((src[i] & 1) == 0) {
            dest[out_index++] = src[i];
        }
        if (i + 1 < n && (src[i + 1] & 1) == 0) {
            dest[out_index++] = src[i + 1];
        }
    }
}