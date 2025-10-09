#include <stddef.h>
#include <stdint.h>

int max_elt(int32_t *arr, size_t len) {
    if (len <= 0) {
        return INT32_MIN;
    }

    size_t idx = 0;
    int32_t max_value = INT32_MIN;

    // Loop to process main portion of the array in chunks of 8 integers
    while (idx + 7 < len) {
        for (size_t i = 0; i < 8; ++i) {
            if (arr[idx + i] > max_value) {
                max_value = arr[idx + i];
            }
        }
        idx += 8;
    }

    // Process any remaining elements
    while (idx < len) {
        if (arr[idx] > max_value) {
            max_value = arr[idx];
        }
        idx++;
    }

    return max_value;
}