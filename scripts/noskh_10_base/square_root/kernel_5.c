#include <math.h>

void square_root(float *array, int length) {
    if (length <= 0) return;

    int i = 0;
    for (; i <= length - 4; i += 4) {
        array[i] = sqrtf(array[i]);
        array[i + 1] = sqrtf(array[i + 1]);
        array[i + 2] = sqrtf(array[i + 2]);
        array[i + 3] = sqrtf(array[i + 3]);
    }

    for (; i < length; i++) {
        array[i] = sqrtf(array[i]);
    }
}