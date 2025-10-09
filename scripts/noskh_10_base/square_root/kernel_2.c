#include <math.h>

void square_root(float *array, int size) {
    if (size <= 0) return;
    for (int i = 0; i < size; ++i) {
        if (array[i] > 0) {
            array[i] = sqrtf(array[i]);
        }
    }
}