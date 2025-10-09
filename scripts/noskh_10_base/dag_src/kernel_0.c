#include <stdbool.h>

bool check_arrays(int *array1, int *array2, int size) {
    if (size <= 0) return false;

    int block_size = size & ~7;
    int i = 0;

    if (size >= 8) {
        for (i = 0; i < block_size; i += 8) {
            // Compare 8 integers at a time; if any are non-zero, return true
            if (array1[i] != 0 || array1[i + 1] != 0 ||
                array1[i + 2] != 0 || array1[i + 3] != 0 ||
                array1[i + 4] != 0 || array1[i + 5] != 0 ||
                array1[i + 6] != 0 || array1[i + 7] != 0) {
                return true;
            }
        }
    }

    // Check remaining elements
    for (; i < size; i++) {
        if (array1[i] != 0) return true;
    }

    return false;
}