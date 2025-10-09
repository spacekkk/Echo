#include <stddef.h>
#include <stdint.h>

void subtract_of_min_reverse(int32_t *a, int32_t *b, int32_t *out, size_t len) {
    size_t i = 0;
    size_t n = len & ~7;
    size_t rem = len - n;
    
    if (len <= 0) return;

    for (; i < n; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int r_idx = len - 1 - (i + j);
            int min_val = a[r_idx] < b[i + j] ? a[r_idx] : b[i + j];
            out[i + j] = a[i + j] - min_val;
        }
    }

    if (rem & 1) {
        for (; i < len; ++i) {
            int r_idx = len - 1 - i;
            int min_val = a[r_idx] < b[i] ? a[r_idx] : b[i];
            out[i] = a[i] - min_val;
        }
    } else {
        for (; i < len; i += 2) {
            for (int j = 0; j < 2; ++j) {
                int r_idx = len - 1 - (i + j);
                int min_val = a[r_idx] < b[i + j] ? a[r_idx] : b[i + j];
                out[i + j] = a[i + j] - min_val;
            }
        }
    }
}