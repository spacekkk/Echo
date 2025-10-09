#include <math.h>

float len(float *arr, int n) {
    float len_squared = 0.0;
    for (int i = 0; i < n; ++i) {
        len_squared += arr[i] * arr[i];
    }
    if (len_squared > 0.0) {
        return sqrtf(len_squared);
    }
    return 0.0;
}