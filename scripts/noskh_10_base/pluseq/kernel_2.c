void pluseq(int *dest, int *src, int count) {
    if (count <= 0) return;
    int i = 0;

    int count4 = count & ~3;
    while (i < count4) {
        dest[i] += src[i];
        dest[i+1] += src[i+1];
        dest[i+2] += src[i+2];
        dest[i+3] += src[i+3];
        i += 4;
    }

    for (; i < count; i++) {
        dest[i] += src[i];
    }
}