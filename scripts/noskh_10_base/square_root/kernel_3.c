#include <math.h>

void square_root(float *arr, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int remainder = n % 4;
    
    for (; i < n - remainder; i += 4) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
        if (arr[i + 1] > 0) arr[i + 1] = sqrtf(arr[i + 1]);
        if (arr[i + 2] > 0) arr[i + 2] = sqrtf(arr[i + 2]);
        if (arr[i + 3] > 0) arr[i + 3] = sqrtf(arr[i + 3]);
    }
    
    for (; i < n; i++) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
    }
}