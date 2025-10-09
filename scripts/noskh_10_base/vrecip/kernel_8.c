#include <stddef.h>

void vrecip(float *arr, size_t n) {
    size_t i = 0;
    size_t end = n & ~3;
    
    if (n > 0) {
        if (n >= 4) {
            for (; i < end; i += 4) {
                arr[i] = 1.0f / arr[i];
                arr[i + 1] = 1.0f / arr[i + 1];
                arr[i + 2] = 1.0f / arr[i + 2];
                arr[i + 3] = 1.0f / arr[i + 3];
            }
        }
        
        for (; i < n; ++i) {
            arr[i] = 1.0f / arr[i];
        }
    }
}