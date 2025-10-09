#include <stddef.h>

void replace_first(int *arr, size_t n) {
    if (n <= 0) return;

    int first_value = arr[0];
    size_t i;
    for (i = 0; i < n; ++i) {
        arr[i] = first_value;
    }
}