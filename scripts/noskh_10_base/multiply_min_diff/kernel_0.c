#include <stdint.h>
#include <stddef.h>

void multiply_min_diff(const int32_t *a, const int32_t *b, int32_t *c, size_t n) {
    if (n <= 0) return;

    int32_t min_diff = 10000;
    size_t aligned_n = n & ~7;

    for (size_t i = 0; i < aligned_n; i+=8) {
        for (size_t j = i; j < i + 8; j++) {
            int32_t diff = a[j] - b[j];
            if (diff < min_diff) {
                min_diff = diff;
            }
        }
    }

    for (size_t i = aligned_n; i < n; i++) {
        int32_t diff = a[i] - b[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    for (size_t i = 0; i < n; i++) {
        c[i] = a[i] - min_diff;
    }
}