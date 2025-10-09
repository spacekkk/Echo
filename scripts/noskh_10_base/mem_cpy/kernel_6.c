#include <stddef.h>

void* mem_cpy(void* dest, const void* src, size_t n) {
    if (n <= 0) {
        return dest;
    }
    
    unsigned char* d = (unsigned char*)dest;
    const unsigned char* s = (const unsigned char*)src;
    
    if (d + n <= s || s + n <= d) {
        if (n >= 32) {
            size_t blocks = n / 32;
            size_t remainder = n % 32;
            size_t i;
            
            for (i = 0; i < blocks; ++i) {
                __builtin_memcpy(d + i * 32, s + i * 32, 32);
            }
            
            if (remainder) {
                __builtin_memcpy(d + i * 32, s + i * 32, remainder);
            }
        } else {
            __builtin_memcpy(d, s, n);
        }
    } else {
        size_t i;
        for (i = 0; i < n; ++i) {
            d[i] = s[i];
        }
    }
    
    return dest;
}