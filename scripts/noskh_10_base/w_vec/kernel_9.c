void w_vec(float *dst, const float *src1, const float *src2, float factor, int count) {
    if (count <= 0) return;

    int i;
    for (i = 0; i < count; i++) {
        dst[i] = src1[i] * factor + src2[i];
    }
}