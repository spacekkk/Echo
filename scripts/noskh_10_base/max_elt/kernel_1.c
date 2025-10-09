#include <stddef.h>
#include <stdint.h>

int max_elt(const int *arr, size_t n) {
    if (n <= 0) return INT32_MIN;

    size_t limit = (n >= 8) ? (n & -8) : 0;
    int max_val = INT32_MIN;

    for (size_t i = 0; i < limit; i += 8) {
        for (size_t j = 0; j < 8; ++j) {
            if (arr[i + j] > max_val) {
                max_val = arr[i + j];
            }
        }
    }

    for (size_t i = limit; i < n; ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }

    return max_val;
}