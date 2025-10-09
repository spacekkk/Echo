void pluseq(int *dest, const int *src, int count) {
    if (count <= 0) return;

    int i = 0;
    if (count >= 8) {
        int unrollCount = count & (~7);
        int j;
        for (j = 0; j < unrollCount; j += 8) {
            dest[j] += src[j];
            dest[j + 1] += src[j + 1];
            dest[j + 2] += src[j + 2];
            dest[j + 3] += src[j + 3];
            dest[j + 4] += src[j + 4];
            dest[j + 5] += src[j + 5];
            dest[j + 6] += src[j + 6];
            dest[j + 7] += src[j + 7];
        }
        i = unrollCount;
    }

    while (i < count) {
        dest[i] += src[i];
        i++;
    }
}