#include <stddef.h>

void replace_first(int *arr, size_t n, int value) {
    size_t i;
    if (n <= 0) return;

    arr[0] = value;
    for (i = 1; i < n; ++i) {
        arr[i] = value;
    }
}