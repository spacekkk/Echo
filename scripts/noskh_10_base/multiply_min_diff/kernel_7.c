#include <stddef.h>

void multiply_min_diff(int *dest, const int *src1, const int *src2, size_t n) {
    if (n <= 0) return;
    
    int min_diff = 10000;
    size_t i;

    for (i = 0; i < n; ++i) {
        int diff = src1[i] - src2[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    for (i = 0; i < n; ++i) {
        dest[i] = src1[i] - min_diff;
    }
}