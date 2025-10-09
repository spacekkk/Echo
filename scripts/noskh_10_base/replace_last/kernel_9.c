#include <stdint.h>

void replace_last(int32_t *array, int size) {
    if (size <= 0) return;

    int32_t last = array[size - 1];
    int i = 0;

    for (i = 0; i < size - 1; i++) {
        array[i] = last;
    }
}