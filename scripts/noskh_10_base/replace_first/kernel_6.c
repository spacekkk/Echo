#include <stddef.h>

void replace_first(int *arr, size_t size, int value) {
    if (size <= 0) {
        return;
    }

    size_t num_blocks = size / 8;
    size_t remaining = size % 8;

    for (size_t i = 0; i < num_blocks; i++) {
        for (size_t j = 0; j < 8; j++) {
            arr[i * 8 + j] = value;
        }
    }

    for (size_t i = 0; i < remaining; i++) {
        arr[num_blocks * 8 + i] = value;
    }
}