void subeq(int *dst, const int *src, int n) {
    if (n <= 0) return;

    int i = 0;
    while (n % 8 != 0 && n > 0) {
        dst[i] -= src[i];
        i++;
        n--;
    }

    for (; n >= 8; n -= 8, i += 8) {
        dst[i] -= src[i];
        dst[i + 1] -= src[i + 1];
        dst[i + 2] -= src[i + 2];
        dst[i + 3] -= src[i + 3];
        dst[i + 4] -= src[i + 4];
        dst[i + 5] -= src[i + 5];
        dst[i + 6] -= src[i + 6];
        dst[i + 7] -= src[i + 7];
    }

    while (n > 0) {
        dst[i] -= src[i];
        i++;
        n--;
    }
}