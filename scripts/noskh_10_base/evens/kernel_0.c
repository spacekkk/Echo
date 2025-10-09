void evens(int *src, int *dst, int len) {
    int count = 0;
    if (len <= 0) return;
    if (len == 1) {
        if ((src[0] & 1) == 0) {
            dst[count] = src[0];
        }
        return;
    }
    int max = len & ~1;
    for (int i = 0; i < max; i += 2) {
        if ((src[i] & 1) == 0) {
            dst[count++] = src[i];
        }
        if ((src[i+1] & 1) == 0) {
            dst[count++] = src[i+1];
        }
    }
    if (max != len && (src[len-1] & 1) == 0) {
        dst[count] = src[len-1];
    }
}