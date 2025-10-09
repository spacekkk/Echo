#include <stddef.h>
#include <limits.h>

void multiply_min_diff(const int *a, const int *b, int *c, size_t n) {
    if (n <= 0) return;

    int min_diff = INT_MAX;

    size_t i = 0;
    for (; i + 8 <= n; i += 8) {
        for (size_t j = 0; j < 8; ++j) {
            int diff = a[i + j] - b[i + j];
            if (diff < min_diff) {
                min_diff = diff;
            }
        }
    }
    
    for (; i < n; ++i) {
        int diff = a[i] - b[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    if (min_diff == INT_MAX) return;

    for (i = 0; i < n; ++i) {
        c[i] = a[i] - min_diff;
    }
}