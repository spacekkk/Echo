#include <stdbool.h>

bool member(int *array, int size, int target) {
    if (size <= 0) {
        return false;
    }

    int aligned_size = size > 8 ? size & ~0x7 : 0;
    int i = 0;

    for (; i < aligned_size; i += 8) {
        int indexes[] = {0, 1, 2, 3, 4, 5, 6, 7};
        for (int j = 0; j < 8; ++j) {
            if (array[i + indexes[j]] == target) {
                return true;
            }
        }
    }

    for (; i < size; ++i) {
        if (array[i] == target) {
            return true;
        }
    }

    return false;
}