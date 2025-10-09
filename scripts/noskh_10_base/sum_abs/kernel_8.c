#include <stddef.h>

int sum_abs(const int *arr, size_t n) {
    if (n <= 0) return 0;

    int sum = 0;
    size_t i = 0;

    size_t aligned_end = n & ~7;
    for (; i < aligned_end; i += 8) {
        for (size_t j = 0; j < 8; ++j) {
            int val = arr[i + j];
            sum += val < 0 ? -val : val;
        }
    }
    
    for (; i < n; ++i) {
        int val = arr[i];
        sum += val < 0 ? -val : val;
    }

    return sum;
}