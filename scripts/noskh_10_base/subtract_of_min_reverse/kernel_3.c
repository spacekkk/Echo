#include <stddef.h>

void subtract_of_min_reverse(size_t len, int *a, int *b, int *result) {
    if (len <= 0) return;

    size_t i, j;
    for (i = 0; i < len / 8; i++) {
        for (j = 0; j < 8; j++) {
            size_t idx = i * 8 + j;
            size_t reverse_idx = len - 1 - idx;
            int min_val = a[reverse_idx] < b[idx] ? a[reverse_idx] : b[idx];
            result[idx] = a[idx] - min_val;
        }
    }

    for (i = len & ~7; i < len; i++) {
        size_t reverse_idx = len - 1 - i;
        int min_val = a[reverse_idx] < b[i] ? a[reverse_idx] : b[i];
        result[i] = a[i] - min_val;
    }
}