#include <math.h>

void square_root(float *array, int length) {
    if (length <= 0) return;
    
    int complete_sets = length / 4 * 4;
    int i = 0;
    for (; i < complete_sets; i += 4) {
        array[i] = (array[i] < 0) ? 0 : sqrtf(array[i]);
        array[i + 1] = (array[i + 1] < 0) ? 0 : sqrtf(array[i + 1]);
        array[i + 2] = (array[i + 2] < 0) ? 0 : sqrtf(array[i + 2]);
        array[i + 3] = (array[i + 3] < 0) ? 0 : sqrtf(array[i + 3]);
    }
    
    for (; i < length; i++) {
        array[i] = (array[i] < 0) ? 0 : sqrtf(array[i]);
    }
}