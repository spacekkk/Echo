#include <stddef.h>

void voffset(int *arr, size_t len, int offset) {
    size_t i;
    size_t full_blocks = len / 8;
    size_t remaining = len % 8;

    if (len <= 0) return;

    for (i = 0; i < full_blocks; i++) {
        size_t index = i * 8;
        arr[index] += offset;
        arr[index + 1] += offset;
        arr[index + 2] += offset;
        arr[index + 3] += offset;
        arr[index + 4] += offset;
        arr[index + 5] += offset;
        arr[index + 6] += offset;
        arr[index + 7] += offset;
    }

    for (i = 0; i < remaining; i++) {
        arr[full_blocks * 8 + i] += offset;
    }
}