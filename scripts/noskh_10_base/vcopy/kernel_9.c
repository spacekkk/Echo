void vcopy(int *src, int *dest, int n) {
    if (n <= 0)
        return;
    
    int i = 0;
    if (n >= 8) {
        if ((src + n <= dest) || (dest + n <= src)) {
            int blocks = n / 8;
            for (i = 0; i < blocks * 8; i += 8) {
                dest[i] = src[i];
                dest[i + 1] = src[i + 1];
                dest[i + 2] = src[i + 2];
                dest[i + 3] = src[i + 3];
                dest[i + 4] = src[i + 4];
                dest[i + 5] = src[i + 5];
                dest[i + 6] = src[i + 6];
                dest[i + 7] = src[i + 7];
            }
        } else {
            int aligned_blocks = (n / 32) * 32;
            int tail_elements = n % 32;
            if (aligned_blocks >= 32) {
                for (i = 0; i < aligned_blocks; i += 32) {
                    for (int j = 0; j < 32; j++) {
                        dest[i + j] = src[i + j];
                    }
                }
            }
            if (tail_elements > 0) {
                for (int k = aligned_blocks; k < n; k++) {
                    dest[k] = src[k];
                }
            }
            return;
        }
    }

    for (; i < n; i++) {
        dest[i] = src[i];
    }
}