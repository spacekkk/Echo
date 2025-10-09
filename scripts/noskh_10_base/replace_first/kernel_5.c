#include <stddef.h>

void replace_first(int *array, size_t n, int value) {
    if (n <= 0) return;

    size_t i = 0;
    while (i < n) {
        array[i] = value;
        i++;
    }
}