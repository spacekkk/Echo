#include <stddef.h>

void vcopy(int *dst, const int *src, size_t n) {
    if (n <= 0) {
        return;
    }

    if (n < 8 || (dst + n <= src) || (src + n <= dst)) {
        size_t i;
        for (i = 0; i < n; i++) {
            dst[i] = src[i];
        }
        return;
    }

    size_t n8 = n & ~7;
    size_t n32 = n & ~31;

    for (size_t i = 0; i < n32; i += 32) {
        dst[i] = src[i];
        dst[i+1] = src[i+1];
        dst[i+2] = src[i+2];
        dst[i+3] = src[i+3];
        dst[i+4] = src[i+4];
        dst[i+5] = src[i+5];
        dst[i+6] = src[i+6];
        dst[i+7] = src[i+7];
        dst[i+8] = src[i+8];
        dst[i+9] = src[i+9];
        dst[i+10] = src[i+10];
        dst[i+11] = src[i+11];
        dst[i+12] = src[i+12];
        dst[i+13] = src[i+13];
        dst[i+14] = src[i+14];
        dst[i+15] = src[i+15];
        dst[i+16] = src[i+16];
        dst[i+17] = src[i+17];
        dst[i+18] = src[i+18];
        dst[i+19] = src[i+19];
        dst[i+20] = src[i+20];
        dst[i+21] = src[i+21];
        dst[i+22] = src[i+22];
        dst[i+23] = src[i+23];
        dst[i+24] = src[i+24];
        dst[i+25] = src[i+25];
        dst[i+26] = src[i+26];
        dst[i+27] = src[i+27];
        dst[i+28] = src[i+28];
        dst[i+29] = src[i+29];
        dst[i+30] = src[i+30];
        dst[i+31] = src[i+31];
    }

    for (size_t i = n32; i < n8; i += 8) {
        dst[i] = src[i];
        dst[i+1] = src[i+1];
        dst[i+2] = src[i+2];
        dst[i+3] = src[i+3];
        dst[i+4] = src[i+4];
        dst[i+5] = src[i+5];
        dst[i+6] = src[i+6];
        dst[i+7] = src[i+7];
    }

    for (size_t i = n8; i < n; i++) {
        dst[i] = src[i];
    }
}