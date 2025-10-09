#include <stddef.h>

void diveq(int *array1, const int *array2, size_t length) {
    if (length <= 0) return;

    size_t i = 0;
    if (length > 1) {
        size_t limit = length & ~1;
        for (; i < limit; i += 2) {
            array1[i] /= array2[i];
            array1[i + 1] /= array2[i + 1];
        }
    }

    if (length & 1) {
        array1[i] /= array2[i];
    }
}