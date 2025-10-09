void vcopy(int *dest, int *src, int n) {
    if (n <= 0) return;

    if (n >= 8 && (dest + n <= src || src + n <= dest)) {
        int blocks = n / 8;
        int remainder = n % 8;

        while (blocks--) {
            dest[0] = src[0];
            dest[1] = src[1];
            dest[2] = src[2];
            dest[3] = src[3];
            dest[4] = src[4];
            dest[5] = src[5];
            dest[6] = src[6];
            dest[7] = src[7];
            dest += 8;
            src += 8;
        }

        while (remainder--) {
            *dest++ = *src++;
        }
    } else {
        for (int i = 0; i < n; i++) {
            dest[i] = src[i];
        }
    }
}