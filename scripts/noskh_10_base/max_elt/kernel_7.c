#include <stdint.h>
#include <stddef.h>

int max_elt(int *arr, size_t n) {
    if (n <= 0) {
        return 0x80000000; // Smallest signed 32-bit integer
    }

    size_t simd_count = n / 8;
    size_t remaining = n % 8;

    int32_t max_sse = 0x80000000;
    int32_t max_scalar = max_sse;

    size_t i = 0;
    
    for (; i < simd_count * 8; i += 8) {
        int32_t temp_max = 0x80000000;
        for (int j = 0; j < 8; ++j) {
            if (arr[i + j] > temp_max) {
                temp_max = arr[i + j];
            }
        }
        if (temp_max > max_sse) {
            max_sse = temp_max;
        }
    }

    for (; i < n; ++i) {
        if (arr[i] > max_scalar) {
            max_scalar = arr[i];
        }
    }

    return max_sse > max_scalar ? max_sse : max_scalar;
}