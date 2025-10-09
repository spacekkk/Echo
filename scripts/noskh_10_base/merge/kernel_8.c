void merge(int *dst, int *src1, int n1, int *src2, int n2) {
    int n = n1 + n2;
    if (n <= 0) return;

    int i = 0, i1 = 0, i2 = 0;
    while (i < n) {
        if (i1 < n1 && i2 < n2) {
            if (src1[i1] < src2[i2]) {
                dst[i] = src1[i1];
                i1++;
            } else {
                dst[i] = src2[i2];
                i2++;
            }
        } else if (i1 < n1) {
            dst[i] = src1[i1];
            i1++;
        } else {
            dst[i] = src2[i2];
            i2++;
        }
        i++;
    }
}