#include <math.h>

void square_root(float* array, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int n4 = n & ~3;
    
    while (i < n4) {
        if (array[i] >= 0.0f) {
            array[i] = sqrtf(array[i]);
        }
        if (array[i + 1] >= 0.0f) {
            array[i + 1] = sqrtf(array[i + 1]);
        }
        if (array[i + 2] >= 0.0f) {
            array[i + 2] = sqrtf(array[i + 2]);
        }
        if (array[i + 3] >= 0.0f) {
            array[i + 3] = sqrtf(array[i + 3]);
        }
        i += 4;
    }
    
    while (i < n) {
        if (array[i] >= 0.0f) {
            array[i] = sqrtf(array[i]);
        }
        i++;
    }
}