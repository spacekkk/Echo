#include <stdint.h>
#include <stdbool.h>

bool mirror_image(const int32_t *src, const int32_t *dst, size_t length) {
    if (length <= 0) {
        return true;
    }
    
    if (length >= 8) {
        size_t i;
        size_t limit = length & ~7;
        
        for (i = 0; i < limit; i += 8) {
            if (*(uint64_t *)&src[i] != *(uint64_t *)&dst[length - i - 8]) {
                return false;
            }
        }
        
        for (; i < length; ++i) {
            if (src[i] != dst[length - i - 1]) {
                return false;
            }
        }
    } else {
        size_t i;
        
        for (i = 0; i < length; ++i) {
            if (src[i] != dst[length - i - 1]) {
                return false;
            }
        }
    }
    
    return true;
}