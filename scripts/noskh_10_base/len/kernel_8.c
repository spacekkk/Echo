#include <math.h>

float len(const float *arr, int size) {
    float sum = 0.0f;
    if (size <= 0) return sum;

    int vectorized_end = size & ~3;
    for (int i = 0; i < vectorized_end; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    
    for (int i = vectorized_end; i < size; ++i) {
        sum += arr[i] * arr[i];
    }
    
    return sqrtf(sum);
}