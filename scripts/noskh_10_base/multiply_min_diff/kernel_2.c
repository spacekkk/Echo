#include <stdint.h>

void multiply_min_diff(int32_t *out, const int32_t *arr1, const int32_t *arr2, int n) {
    if (n <= 0) return;
    
    int32_t min_diff = 10000;
    
    if (n >= 8) {
        int32_t aligned_size = (n & ~7);
        
        for (int i = 0; i < aligned_size; i += 8) {
            for (int j = 0; j < 8; ++j) {
                int32_t diff = arr1[i + j] - arr2[i + j];
                if (diff < min_diff) min_diff = diff;
            }
        }
        
        for (int i = aligned_size; i < n; ++i) {
            int32_t diff = arr1[i] - arr2[i];
            if (diff < min_diff) min_diff = diff;
        }
    } else {
        for (int i = 0; i < n; ++i) {
            int32_t diff = arr1[i] - arr2[i];
            if (diff < min_diff) min_diff = diff;
        }
    }

    if (n <= 0) return;
    
    if (n >= 8) {
        int32_t aligned_size = (n & ~7);
        
        for (int i = 0; i < aligned_size; i += 8) {
            for (int j = 0; j < 8; ++j) {
                out[i + j] = arr1[i + j] - min_diff;
            }
        }
        
        for (int i = aligned_size; i < n; ++i) {
            out[i] = arr1[i] - min_diff;
        }
    } else {
        for (int i = 0; i < n; ++i) {
            out[i] = arr1[i] - min_diff;
        }
    }
}