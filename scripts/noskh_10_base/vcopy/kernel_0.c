void vcopy(int *dst, int *src, int n) {
    if (n <= 0) return;
    
    if (n >= 8) {
        if (!((dst + n < src) || (src + n < dst))) {
            int *src_end = src + n;
            int *dst_end = dst + n;
            int blocks = (n >> 3) + ((n & 7) != 0);
            int large_blocks = n / 32;

            for (int i = 0; i < large_blocks * 32; i += 32) {
                __builtin_memcpy(dst + i, src + i, 32 * sizeof(int));
            }

            if (large_blocks * 32 < n) {
                __builtin_memcpy(dst + large_blocks * 32, src + large_blocks * 32, (n - large_blocks * 32) * sizeof(int));
            }
        }
    }

    for (int i = 0; i < n; i++) {
        dst[i] = src[i];
    }
}