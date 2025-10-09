#include <stddef.h>

void replace_first(int *arr, size_t len) {
    if (len <= 0) return;
    int value = arr[0];
    size_t i;
    for (i = 0; i < len; ++i) {
        arr[i] = value;
    }
}