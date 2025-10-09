#include <stddef.h>

void w_vec(float *dst, const float *src1, const float *src2, size_t len, float scalar) {
    if (len <= 0) return;

    size_t i = 0;
    if (len >= 8 && scalar != 0.0f) {
        for (; i <= len - 8; i += 8) {
            dst[i] = src1[i] * scalar + src2[i];
            dst[i + 1] = src1[i + 1] * scalar + src2[i + 1];
            dst[i + 2] = src1[i + 2] * scalar + src2[i + 2];
            dst[i + 3] = src1[i + 3] * scalar + src2[i + 3];
            dst[i + 4] = src1[i + 4] * scalar + src2[i + 4];
            dst[i + 5] = src1[i + 5] * scalar + src2[i + 5];
            dst[i + 6] = src1[i + 6] * scalar + src2[i + 6];
            dst[i + 7] = src1[i + 7] * scalar + src2[i + 7];
        }
    }

    for (; i < len; ++i) {
        dst[i] = src1[i] * scalar + src2[i];
    }
}