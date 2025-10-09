#include <stddef.h>

float len_sq(const float *arr, size_t n) {
    if (n <= 0) return 0.0f;
    
    float sum = 0.0f;
    size_t i = 0;
    
    size_t n4 = n & ~3;
    for (; i < n4; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i+1] * arr[i+1];
        sum += arr[i+2] * arr[i+2];
        sum += arr[i+3] * arr[i+3];
    }
    
    for (; i < n; ++i) {
        sum += arr[i] * arr[i];
    }
    
    return sum;
}