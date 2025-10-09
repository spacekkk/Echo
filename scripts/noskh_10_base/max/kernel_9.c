#include <stddef.h>

size_t max(const int *arr, size_t len) {
    if (len == 0) return SIZE_MAX;

    size_t idx = SIZE_MAX;
    int max_val = INT_MIN;

    size_t offset = len & ~3;
    size_t i = 0;
    
    for (; i < offset; i += 4) {
        if (arr[i] > max_val) { max_val = arr[i]; idx = i; }
        if (arr[i + 1] > max_val) { max_val = arr[i + 1]; idx = i + 1; }
        if (arr[i + 2] > max_val) { max_val = arr[i + 2]; idx = i + 2; }
        if (arr[i + 3] > max_val) { max_val = arr[i + 3]; idx = i + 3; }
    }

    while (i < len) {
        if (arr[i] > max_val) { max_val = arr[i]; idx = i; }
        i++;
    }

    return idx;
}