void matadd(int *dst, int *src, int n, int m) {
    if (m <= 0 || n <= 0) return;

    int aligned_cols = m & ~7;
    int rows = m / 8;
    int partial_rows = rows & ~1;

    for (int i = 0; i < n; i++) {
        int offset = i * m;
        for (int j = 0; j < rows; j += partial_rows) {
            for (int k = 0; k < aligned_cols; k += 8) {
                dst[offset + k]     = src[offset + k]     + dst[offset + k];
                dst[offset + k + 1] = src[offset + k + 1] + dst[offset + k + 1];
                dst[offset + k + 2] = src[offset + k + 2] + dst[offset + k + 2];
                dst[offset + k + 3] = src[offset + k + 3] + dst[offset + k + 3];
                dst[offset + k + 4] = src[offset + k + 4] + dst[offset + k + 4];
                dst[offset + k + 5] = src[offset + k + 5] + dst[offset + k + 5];
                dst[offset + k + 6] = src[offset + k + 6] + dst[offset + k + 6];
                dst[offset + k + 7] = src[offset + k + 7] + dst[offset + k + 7];
            }
            for (int k = aligned_cols; k < m; ++k) {
                dst[offset + k] = src[offset + k] + dst[offset + k];
            }
        }
    }
}