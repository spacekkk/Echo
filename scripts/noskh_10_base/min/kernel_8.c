#include <stdint.h>
#include <stddef.h>

size_t min(int *arr, size_t n) {
    if (n <= 0) return SIZE_MAX;
    
    size_t index = SIZE_MAX;
    int min_val = INT32_MAX;
    size_t aligned_n = (n & ~3);
    size_t i = 0;

    while (i < aligned_n) {
        int v0 = arr[i];
        int v1 = arr[i + 1];
        int v2 = arr[i + 2];
        int v3 = arr[i + 3];
        
        if (v0 < min_val) { min_val = v0; index = i; }
        if (v1 < min_val) { min_val = v1; index = i + 1; }
        if (v2 < min_val) { min_val = v2; index = i + 2; }
        if (v3 < min_val) { min_val = v3; index = i + 3; }
        
        i += 4;
    }

    while (i < n) {
        int v = arr[i];
        if (v < min_val) { min_val = v; index = i; }
        i++;
    }

    return index;
}