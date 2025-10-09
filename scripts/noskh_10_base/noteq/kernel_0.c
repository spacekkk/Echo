#include <stddef.h>
#include <stdint.h>

int noteq(const int *a, const int *b, size_t n) {
    if(n <= 0) {
        return 0;
    }

    size_t i = 0;
    size_t aligned_n = n & ~7;
    if(aligned_n >= 8) {
        uint64_t equal_data0 = 0;
        uint64_t equal_data1 = 0;
        
        for(i = 0; i < aligned_n; i += 8) {
            equal_data0 |= ((uint64_t)(a[i + 0] == b[i + 0])) << 0 |
                           ((uint64_t)(a[i + 1] == b[i + 1])) << 8 |
                           ((uint64_t)(a[i + 2] == b[i + 2])) << 16 |
                           ((uint64_t)(a[i + 3] == b[i + 3])) << 24;
            
            equal_data1 |= ((uint64_t)(a[i + 4] == b[i + 4])) << 0 |
                           ((uint64_t)(a[i + 5] == b[i + 5])) << 8 |
                           ((uint64_t)(a[i + 6] == b[i + 6])) << 16 |
                           ((uint64_t)(a[i + 7] == b[i + 7])) << 24;
            
            if (~equal_data0 | ~equal_data1) {
                return 1;
            }
        }

        if(i < n) {
            for(; i < n; i++) {
                if(a[i] != b[i]) {
                    return 1;
                }
            }
        }
    } else {
        for(i = 0; i < n; i++) {
            if(a[i] != b[i]) {
                return 1;
            }
        }
    }

    return 0;
}