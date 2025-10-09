#include <stddef.h>

void replace_last(int* arr, size_t n) {
    if (n <= 0) return;

    int last = arr[n - 1];
    size_t full_blocks = n / 8;
    size_t remainder = n % 8;
    size_t i = 0;

    for (; i < 8 * full_blocks; i += 8) {
        arr[i] = last;
        arr[i + 1] = last;
        arr[i + 2] = last;
        arr[i + 3] = last;
        arr[i + 4] = last;
        arr[i + 5] = last;
        arr[i + 6] = last;
        arr[i + 7] = last;
    }

    for (; i < n; ++i) {
        arr[i] = last;
    }
}