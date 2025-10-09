#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

bool noteq(int *arr1, int *arr2, size_t size) {
    if (size <= 0) return false;

    size_t simd_parts = size / 8;
    size_t remainder = size % 8;
    int simd_equal = 0xFFFFFFFF;
    const uint8_t* uarr1 = (const uint8_t*)arr1;
    const uint8_t* uarr2 = (const uint8_t*)arr2;

    for (size_t i = 0; i < simd_parts; ++i) {
        for (size_t j = 0; j < 8; ++j) {
            if (uarr1[i * 32 + j] != uarr2[i * 32 + j]) {
                simd_equal = 0;
                break;
            }
        }
        if (!simd_equal) break;
    }

    if (!simd_equal) {
        for (size_t i = simd_parts * 8; i < size; ++i) {
            if (arr1[i] != arr2[i]) return true;
        }
        return false;
    }

    size_t start = simd_parts * 8;
    for (size_t i = start; i < start + remainder; ++i) {
        if (arr1[i] != arr2[i]) return true;
    }

    return false;
}