void subeq(int *dst, int *src, int n) {
    if (n <= 0) return;

    int i = 0;
    if (n < 8 || ((size_t)(dst + n) <= (size_t)src) || ((size_t)(src + n) <= (size_t)dst)) {
        for (; i < n; i++) {
            dst[i] -= src[i];
        }
    } else {
        int unaligned_elements = n & 7;
        int full_blocks = n / 8;

        if (unaligned_elements) {
            for (int j = 0; j < unaligned_elements; j++, i++) {
                dst[i] -= src[i];
            }
        }

        if (full_blocks) {
            int blocks = full_blocks & ~1;
            for (int j = 0; j < blocks; j++) {
                dst[i] -= src[i];
                dst[i + 1] -= src[i + 1];
                dst[i + 2] -= src[i + 2];
                dst[i + 3] -= src[i + 3];
                dst[i + 4] -= src[i + 4];
                dst[i + 5] -= src[i + 5];
                dst[i + 6] -= src[i + 6];
                dst[i + 7] -= src[i + 7];
                i += 8;
            }

            if (full_blocks & 1) {
                dst[i] -= src[i];
                dst[i + 1] -= src[i + 1];
                dst[i + 2] -= src[i + 2];
                dst[i + 3] -= src[i + 3];
                dst[i + 4] -= src[i + 4];
                dst[i + 5] -= src[i + 5];
                dst[i + 6] -= src[i + 6];
                dst[i + 7] -= src[i + 7];
            }
        }
    }
}