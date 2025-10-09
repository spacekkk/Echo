#include <stddef.h>

void subtract_of_min_reverse(const int* a, const int* b, int* c, size_t n) {
    if (n <= 0) return;

    size_t min_depth = 0;
    if (n >= 8) {
        size_t m = n & ~0x7;
        for (size_t i = 0; i < m; i += 8) {
            for (size_t j = 0; j < 8; ++j) {
                size_t k = i + j;
                size_t rk = n - 1 - k;
                int min = a[rk] < b[rk] ? a[rk] : b[rk];
                c[k] = a[k] - min;
            }
        }
        min_depth = m;
    }

    for (size_t i = min_depth; i < n; ++i) {
        size_t ri = n - 1 - i;
        int min = a[ri] < b[ri] ? a[ri] : b[ri];
        c[i] = a[i] - min;
    }
}