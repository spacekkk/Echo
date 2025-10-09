#include <limits.h>

int min(int *arr, int n) {
    if (n <= 0) {
        return UINT_MAX;
    }

    int min_val = INT_MAX;
    int min_idx = -1;
    int aligned_n = n & ~3;
    
    for (int i = 0; i < aligned_n; i += 4) {
        for (int j = 0; j < 4; ++j) {
            int val = arr[i + j];
            if (val < min_val) {
                min_val = val;
                min_idx = i + j;
            }
        }
    }
  
    for (int i = aligned_n; i < n; ++i) {
        int val = arr[i];
        if (val < min_val) {
            min_val = val;
            min_idx = i;
        }
    }

    return min_idx;
}