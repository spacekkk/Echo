#include <stdint.h>

uint32_t max(int32_t *arr, int32_t n) {
    int32_t max_val = INT32_MIN;
    uint32_t max_index = UINT32_MAX;
    int32_t i = 0;
    
    if (n <= 0) {
        return max_index;
    }
    
    while (i <= n - 4) {
        if (arr[i] > max_val) {
            max_val = arr[i];
            max_index = i;
        }
        if (arr[i + 1] > max_val) {
            max_val = arr[i + 1];
            max_index = i + 1;
        }
        if (arr[i + 2] > max_val) {
            max_val = arr[i + 2];
            max_index = i + 2;
        }
        if (arr[i + 3] > max_val) {
            max_val = arr[i + 3];
            max_index = i + 3;
        }
        i += 4;
    }
    
    while (i < n) {
        if (arr[i] > max_val) {
            max_val = arr[i];
            max_index = i;
        }
        ++i;
    }
    
    return max_index;
}