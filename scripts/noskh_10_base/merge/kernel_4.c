void merge(int *dest, const int *src1, int len1, const int *src2, int len2) {
    int total_len = len1 + len2;
    if (total_len <= 0) return;

    int i = 0, j = 0, k = 0;
    while (k < total_len) {
        if (i >= len1) {
            dest[k++] = src2[j++];
        } else if (j >= len2) {
            dest[k++] = src1[i++];
        } else if (src1[i] <= src2[j]) {
            dest[k++] = src1[i++];
        } else {
            dest[k++] = src2[j++];
        }
    }
}