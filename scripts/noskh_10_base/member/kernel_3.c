#include <stdbool.h>

bool member(int *array, int size, int value) {
    if (size <= 0) {
        return false;
    }

    int i = 0;
    if (size >= 8) {
        for (; i <= size - 8; i += 8) {
            if (array[i] == value || array[i+1] == value ||
                array[i+2] == value || array[i+3] == value ||
                array[i+4] == value || array[i+5] == value ||
                array[i+6] == value || array[i+7] == value) {
                return true;
            }
        }
    }

    for (; i < size; ++i) {
        if (array[i] == value) {
            return true;
        }
    }

    return false;
}