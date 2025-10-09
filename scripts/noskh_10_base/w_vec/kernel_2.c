void w_vec(float *dst, const float *src1, const float *src2, float scalar, int len) {
    int i;
    for (i = 0; i < len; i++) {
        dst[i] = src1[i] * scalar + src2[i];
    }
}