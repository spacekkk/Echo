#include <stddef.h>

int eq(const int *array1, const int *array2, size_t length) {
    if (length <= 0) {
        return 1;
    }

    size_t i = 0;
    size_t aligned_length = (length / 8) * 8;

    while (i < aligned_length) {
        for (size_t j = 0; j < 8; ++j) {
            if (array1[i + j] != array2[i + j]) {
                return 0;
            }
        }
        i += 8;
    }

    while (i < length) {
        if (array1[i] != array2[i]) {
            return 0;
        }
        i++;
    }

    return 1;
}