#include <stddef.h>
#include <stdint.h>

void replace_first(int32_t *arr, size_t n) {
    if (n <= 0) return;

    int32_t first_value = arr[0];
    size_t i;

    for (i = 0; i < n; ++i) {
        arr[i] = first_value;
    }
}