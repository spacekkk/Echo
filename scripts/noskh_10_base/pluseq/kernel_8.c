void pluseq(int *dest, const int *src, int count) {
    int i = 0;

    if (count <= 0) return;

    int count8 = count & ~7;

    for (; i < count8; i += 8) {
        dest[i] += src[i];
        dest[i + 1] += src[i + 1];
        dest[i + 2] += src[i + 2];
        dest[i + 3] += src[i + 3];
        dest[i + 4] += src[i + 4];
        dest[i + 5] += src[i + 5];
        dest[i + 6] += src[i + 6];
        dest[i + 7] += src[i + 7];
    }

    for (; i < count; ++i) {
        dest[i] += src[i];
    }
}