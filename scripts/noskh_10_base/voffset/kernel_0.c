#include <stddef.h>

void voffset(int *array, int offset, int length) {
    if (length <= 0) return;

    size_t i;
    if (length >= 8) {
        int aligned_offset = length & -8;
        size_t aligned_length = (aligned_offset - 8) / 8 + 1;
        
        for (i = 0; i < aligned_length * 8; i += 8) {
            array[i] += offset;
            array[i + 1] += offset;
            array[i + 2] += offset;
            array[i + 3] += offset;
            array[i + 4] += offset;
            array[i + 5] += offset;
            array[i + 6] += offset;
            array[i + 7] += offset;
        }

        if (length & 1) {
            array[i] += offset;
            array[i + 1] += offset;
        }

        for (; i < length; i++) {
            array[i] += offset;
        }
    } else {
        for (i = 0; i < length; i++) {
            array[i] += offset;
        }
    }
}