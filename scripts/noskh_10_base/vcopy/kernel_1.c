void vcopy(int *dst, int *src, long n) {
    if (n <= 0)
        return;

    if ((n >= 8) && ((src + n <= dst) || (dst + n <= src))) {
        long long_blocks = (n - 8) / 8 + 1;
        int remainder = n - long_blocks * 8;
        
        for (long i = 0; i < long_blocks; i++) {
            __asm__("movups (%0), %%xmm0\n"
                    "movups 16(%0), %%xmm1\n"
                    "movups %%xmm0, (%1)\n"
                    "movups %%xmm1, 16(%1)\n"
                    "movups 32(%0), %%xmm0\n"
                    "movups 48(%0), %%xmm1\n"
                    "movups %%xmm0, 32(%1)\n"
                    "movups %%xmm1, 48(%1)\n"
                    "movups 64(%0), %%xmm0\n"
                    "movups 80(%0), %%xmm1\n"
                    "movups %%xmm0, 64(%1)\n"
                    "movups %%xmm1, 80(%1)\n"
                    "movups 96(%0), %%xmm0\n"
                    "movups 112(%0), %%xmm1\n"
                    "movups %%xmm0, 96(%1)\n"
                    "movups %%xmm1, 112(%1)\n"
                    : 
                    : "r"(src + i * 32), "r"(dst + i * 32)
                    : "xmm0", "xmm1");
        }

        for (int i = n - remainder; i < n; i++) {
            dst[i] = src[i];
        }
    } else {
        for (int i = 0; i < n; i++) {
            dst[i] = src[i];
        }
    }
}