void vmul(int *dst, const int *src1, const int *src2, int count) {
    if (count <= 0) return;

    int i = 0;
    for (; i + 7 < count; i += 8) {
        dst[i] = src1[i] * src2[i];
        dst[i+1] = src1[i+1] * src2[i+1];
        dst[i+2] = src1[i+2] * src2[i+2];
        dst[i+3] = src1[i+3] * src2[i+3];
        dst[i+4] = src1[i+4] * src2[i+4];
        dst[i+5] = src1[i+5] * src2[i+5];
        dst[i+6] = src1[i+6] * src2[i+6];
        dst[i+7] = src1[i+7] * src2[i+7];
    }

    for (; i < count; i++) {
        dst[i] = src1[i] * src2[i];
    }
}