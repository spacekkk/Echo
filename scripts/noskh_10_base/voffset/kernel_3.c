#include <stddef.h>

void voffset(int *arr, size_t len, int offset) {
    if (len <= 0) return;
    
    size_t i = 0;
    
    if (len >= 8) {
        size_t aligned_len = len & ~7;
        size_t remainder = len - aligned_len;
        
        for (; i < aligned_len; i += 8) {
            arr[i]     += offset;
            arr[i + 1] += offset;
            arr[i + 2] += offset;
            arr[i + 3] += offset;
            arr[i + 4] += offset;
            arr[i + 5] += offset;
            arr[i + 6] += offset;
            arr[i + 7] += offset;
        }
        
        if (remainder > 0) {
            for (; i < len; ++i) {
                arr[i] += offset;
            }
        }
    } else {
        for (; i < len; ++i) {
            arr[i] += offset;
        }
    }
}