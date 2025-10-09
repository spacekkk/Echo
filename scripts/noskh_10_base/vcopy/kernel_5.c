void vcopy(int *src, int *dst, int n) {
    if (n <= 0) return;

    if (n >= 8) {
        int *end_src = src + n;
        int *end_dst = dst + n;
     
        if ((dst + n > src && dst < src) || (src + n > dst && src < dst)) {
            for (int i = 0; i < n; i++) {
                dst[i] = src[i];
            }
            return;
        }

        int aligned_n = (n / 8) * 8;

        for (int i = 0; i < aligned_n; i += 8) {
            dst[i] = src[i];
            dst[i+1] = src[i+1];
            dst[i+2] = src[i+2];
            dst[i+3] = src[i+3];
            dst[i+4] = src[i+4];
            dst[i+5] = src[i+5];
            dst[i+6] = src[i+6];
            dst[i+7] = src[i+7];
        }

        src += aligned_n;
        dst += aligned_n;
        n -= aligned_n;
    }

    for (int i = 0; i < n; i++) {
        dst[i] = src[i];
    }
}