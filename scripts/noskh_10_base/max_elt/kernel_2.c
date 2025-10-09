#include <stdint.h>
#include <stdlib.h>
#include <limits.h>

int max_elt(const int32_t* array, size_t n) {
    if (n <= 0) return INT_MIN;

    int32_t max_value = INT_MIN;
    
    // SIMD processing until n is a multiple of 8
    size_t i = 0;
    size_t simd_iters = n / 8;
    simd_iters *= 8;

    while (i < simd_iters) {
        for (size_t j = i; j < i + 8; ++j) {
            if (array[j] > max_value) {
                max_value = array[j];
            }
        }
        i += 8;
    }

    // Scalar remainder
    for (; i < n; ++i) {
        if (array[i] > max_value) {
            max_value = array[i];
        }
    }

    return max_value;
}