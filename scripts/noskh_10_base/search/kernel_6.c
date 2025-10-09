#include <stdint.h>

uint32_t search(int32_t* array, uint32_t size, int32_t target) {
    if (size <= 0) {
        return 0xFFFFFFFF;
    }

    uint32_t index = 0xFFFFFFFF;
    uint32_t i = (size == 1 ? size : size & ~1);

    for (uint32_t j = 0; j < i; j += 2) {
        if (index == 0xFFFFFFFF) {
            if (array[j] == target) {
                index = j;
            }
        }
        if (index == 0xFFFFFFFF) {
            if (array[j + 1] == target) {
                index = j + 1;
            }
        }
    }
    if (index == 0xFFFFFFFF && i < size && array[i] == target) {
        index = i;
    }

    return index;
}