#include <math.h>

float len(float *arr, int size) {
    if (size <= 0) return 0.0f;
    int aligned_end = size & ~3;
    int unaligned_start = size & 3;
    float sum = 0.0f;
    
    for (int i = 0; i < aligned_end; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    
    for (int i = aligned_end; i < size; ++i) {
        sum += arr[i] * arr[i];
    }

    return sqrtf(sum);
}