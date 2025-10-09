#include <stddef.h>
#include <stdint.h>

void replace_first(int32_t *arr, size_t n) {
    if (n <= 0) return;

    int32_t value = arr[0];
    size_t count = n < 8 ? n : n / 8 * 8;
    for (size_t i = 0; i < count; ++i) {
        arr[i] = value;
    }
    for (size_t i = count; i < n; ++i) {
        arr[i] = value;
    }
}