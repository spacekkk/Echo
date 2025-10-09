#include <stddef.h>

void w_vec(float *dst, const float *src1, const float *src2, float scale, size_t n) {
    if (n <= 0) {
        return;
    }

    size_t i = 0;

    while ((i < n) && (((size_t)dst | (size_t)src1 | (size_t)src2) & 31) != 0) {
		dst[i] = src1[i] * scale + src2[i];
		i++;
    }

    if (i + 8 <= n) {
        size_t unalignedOffset = i;
        size_t alignedSize = (n - unalignedOffset) & ~7;
        for (; i < unalignedOffset + alignedSize; i += 8) {
            dst[i] = src1[i] * scale + src2[i];
            dst[i + 1] = src1[i + 1] * scale + src2[i + 1];
            dst[i + 2] = src1[i + 2] * scale + src2[i + 2];
            dst[i + 3] = src1[i + 3] * scale + src2[i + 3];
            dst[i + 4] = src1[i + 4] * scale + src2[i + 4];
            dst[i + 5] = src1[i + 5] * scale + src2[i + 5];
            dst[i + 6] = src1[i + 6] * scale + src2[i + 6];
            dst[i + 7] = src1[i + 7] * scale + src2[i + 7];
        }
    }

    for (; i < n; i++) {
        dst[i] = src1[i] * scale + src2[i];
    }
}