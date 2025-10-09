#include <stddef.h>

int sum_abs(const int *arr, size_t n) {
    int sum = 0;
    
    if (n == 0) {
        return sum;
    }
    
    size_t i = 0;
    size_t limit = n & ~7; // Align n to the nearest lower multiple of 8

    for (; i + 7 < n; i += 8) {
        sum += arr[i]   < 0 ? -arr[i]   : arr[i];
        sum += arr[i+1] < 0 ? -arr[i+1] : arr[i+1];
        sum += arr[i+2] < 0 ? -arr[i+2] : arr[i+2];
        sum += arr[i+3] < 0 ? -arr[i+3] : arr[i+3];
        sum += arr[i+4] < 0 ? -arr[i+4] : arr[i+4];
        sum += arr[i+5] < 0 ? -arr[i+5] : arr[i+5];
        sum += arr[i+6] < 0 ? -arr[i+6] : arr[i+6];
        sum += arr[i+7] < 0 ? -arr[i+7] : arr[i+7];
    }

    for (; i < n; ++i) {
        sum += arr[i] < 0 ? -arr[i] : arr[i];
    }

    return sum;
}