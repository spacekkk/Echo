#include <stddef.h>

void voffset(int *arr, size_t n, int offset) {
    if (n <= 0) {
        return;
    }

    size_t i = 0;
    if (n >= 8) {
        size_t end = n & ~7;
        for (; i < end; i += 8) {
            arr[i] += offset;
            arr[i + 1] += offset;
            arr[i + 2] += offset;
            arr[i + 3] += offset;
            arr[i + 4] += offset;
            arr[i + 5] += offset;
            arr[i + 6] += offset;
            arr[i + 7] += offset;
        }
    }

    for (; i < n; ++i) {
        arr[i] += offset;
    }
}