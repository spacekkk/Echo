void vadd(int *dst, const int *src1, const int *src2, int size) {
    if (size <= 0) return;

    int i = 0;

    while (i < size) {
        if (size - i >= 4) {
            dst[i] = src1[i] + src2[i];
            dst[i+1] = src1[i+1] + src2[i+1];
            dst[i+2] = src1[i+2] + src2[i+2];
            dst[i+3] = src1[i+3] + src2[i+3];
            i += 4;
        } else {
            dst[i] = src1[i] + src2[i];
            i++;
        }
    }
}