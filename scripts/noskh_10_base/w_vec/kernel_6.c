#include <stddef.h>

void w_vec(float *a, float *b, float *c, float multiplier, size_t n) {
    if (n <= 0) {
        return;
    }

    size_t i = 0;
    size_t limit = n & ~7;

    for (; i < limit; i += 8) {
        for (size_t j = 0; j < 8; ++j) {
            c[i + j] = a[i + j] * multiplier + b[i + j];
        }
    }

    for (; i < n; ++i) {
        c[i] = a[i] * multiplier + b[i];
    }
}