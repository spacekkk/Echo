#include <stddef.h>

float len_sq(const float *arr, size_t len) {
    float sum = 0.0f;
    if (len <= 0) return sum;

    size_t i;
    size_t limit = len & ~3;
    for (i = 0; i < limit; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    
    for (; i < len; ++i) {
        sum += arr[i] * arr[i];
    }
    
    return sum;
}