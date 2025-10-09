void vcopy(int *dst, int *src, int n) {
    if (n <= 0) return;
    
    if (n < 8 || (dst + n <= src || src + n <= dst)) {
        for (int i = 0; i < n; i++) {
            dst[i] = src[i];
        }
        return;
    }
    
    int i;
    for (i = 0; i + 7 < n; i += 8) {
        dst[i] = src[i];
        dst[i + 1] = src[i + 1];
        dst[i + 2] = src[i + 2];
        dst[i + 3] = src[i + 3];
        dst[i + 4] = src[i + 4];
        dst[i + 5] = src[i + 5];
        dst[i + 6] = src[i + 6];
        dst[i + 7] = src[i + 7];
    }
    
    for (; i < n; i++) {
        dst[i] = src[i];
    }
}