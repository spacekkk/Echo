#include <stdlib.h>

void vabs(int *arr, size_t size) {
    size_t aligned_size = (size / 8) * 8;
    size_t i = 0;
    for (; i < aligned_size; i += 8) {
        arr[i] = abs(arr[i]);
        arr[i+1] = abs(arr[i+1]);
        arr[i+2] = abs(arr[i+2]);
        arr[i+3] = abs(arr[i+3]);
        arr[i+4] = abs(arr[i+4]);
        arr[i+5] = abs(arr[i+5]);
        arr[i+6] = abs(arr[i+6]);
        arr[i+7] = abs(arr[i+7]);
    }
    for (; i < size; i++) {
        arr[i] = abs(arr[i]);
    }
}