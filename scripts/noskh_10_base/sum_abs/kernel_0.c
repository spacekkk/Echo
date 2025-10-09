#include <stddef.h>

int sum_abs(const int *arr, size_t n) {
    int sum = 0;
    
    if (n == 0) {
        return sum;
    }

    size_t i = 0;
    
    while (n >= 8) {
        for (size_t j = 0; j < 8; ++j) {
            sum += arr[i] < 0 ? -arr[i] : arr[i];
            ++i;
        }
        n -= 8;
    }

    while (i < n) {
        int val = arr[i];
        sum += (val < 0) ? -val : val;
        ++i;
    }

    return sum;
}