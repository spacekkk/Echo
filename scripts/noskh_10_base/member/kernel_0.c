#include <stdbool.h>

bool member(int *array, int length, int value) {
    if (length <= 0) {
        return false;
    }

    int limit = length < 8 ? 0 : length;
    int i = 0;

    for (; i < limit - 7; i += 8) {
        if (array[i] == value || array[i + 1] == value || array[i + 2] == value || array[i + 3] == value ||
            array[i + 4] == value || array[i + 5] == value || array[i + 6] == value || array[i + 7] == value) {
            return true;
        }
    }

    for (; i < length; ++i) {
        if (array[i] == value) {
            return true;
        }
    }

    return false;
}