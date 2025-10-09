#include <stddef.h>
#include <limits.h>

void multiply_min_diff(const int *arr1, const int *arr2, int *output, size_t size) {
    if (size <= 0) return;

    int min_diff = INT_MAX;
    size_t i;
     
    for (i = 0; i < size; ++i) {
        int diff = arr1[i] - arr2[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    if (size >= 8) {
        size_t alignedSize = size & ~3;
        size_t remainder = size - alignedSize;
        size_t j;

        for (i = 0; i < alignedSize; i += 4) {
            output[i] = arr1[i] - min_diff;
            output[i + 1] = arr1[i + 1] - min_diff;
            output[i + 2] = arr1[i + 2] - min_diff;
            output[i + 3] = arr1[i + 3] - min_diff;
        }

        for (j = 0; j < remainder; ++j, ++i) {
            output[i] = arr1[i] - min_diff;
        }
    } else {
        for (i = 0; i < size; ++i) {
            output[i] = arr1[i] - min_diff;
        }
    }
}