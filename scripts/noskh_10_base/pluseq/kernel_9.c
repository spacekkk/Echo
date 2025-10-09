void pluseq(int *dst, const int *src, int n) {
    if (n <= 0) return;
    
    int i = 0;
    while (i < n) {
        if (i <= n - 8) {
            for (int j = 0; j < 8 && i < n; ++j, ++i) {
                dst[i] += src[i];
            }
        } else {
            dst[i] += src[i];
            ++i;
        }
    }
}