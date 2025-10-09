#include <stdint.h>

int32_t search(int32_t* arr, int32_t target, int32_t size) {
    if (size <= 0) {
        return -1;
    }

    int32_t index = -1;
    if (size == 1) {
        if (arr[0] == target) {
            return 0;
        }
        return -1;
    }

    for (int32_t i = 0; i < size; i += 2) {
        if (index == -1 && arr[i] == target) {
            index = i;
        }

        if (i + 1 < size) {
            if (index == -1 && arr[i + 1] == target) {
                return i + 1;
            }
        }
    }
    return index;
}