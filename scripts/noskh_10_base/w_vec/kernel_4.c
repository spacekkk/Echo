void w_vec(float *dst, float *src1, float *src2, float factor, int n) {
    if (n <= 0) return;
    
    int i;

    if (n >= 8) {
        int n8 = n & -8;
        for (i = 0; i < n8; i += 8) {
            dst[i + 0] = src1[i + 0] * factor + src2[i + 0];
            dst[i + 1] = src1[i + 1] * factor + src2[i + 1];
            dst[i + 2] = src1[i + 2] * factor + src2[i + 2];
            dst[i + 3] = src1[i + 3] * factor + src2[i + 3];
            dst[i + 4] = src1[i + 4] * factor + src2[i + 4];
            dst[i + 5] = src1[i + 5] * factor + src2[i + 5];
            dst[i + 6] = src1[i + 6] * factor + src2[i + 6];
            dst[i + 7] = src1[i + 7] * factor + src2[i + 7];
        }
        for (; i < n; ++i) {
            dst[i] = src1[i] * factor + src2[i];
        }
    } else {
        for (i = 0; i < n; ++i) {
            dst[i] = src1[i] * factor + src2[i];
        }
    }
}