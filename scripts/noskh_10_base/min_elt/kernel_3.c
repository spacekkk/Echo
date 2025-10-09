#include <stddef.h>
#include <stdint.h>
#include <limits.h>

int min_elt(const int *arr, size_t n) {
    if (n == 0) return INT_MAX;

    int min_val = INT_MAX;

    for (size_t i = 0; i < n; i++) {
        if (arr[i] < min_val) {
            min_val = arr[i];
        }
    }

    return min_val;
}