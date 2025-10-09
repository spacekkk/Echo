void* mem_cpy(void* dest, const void* src, size_t n) {
    unsigned char* d = (unsigned char*)dest;
    const unsigned char* s = (const unsigned char*)src;
    
    if (n <= 0) return dest;
    
    if (n >= 8) {
        if ((d < s + n) && (s < d + n)) {
            if (n >= 32) {
                size_t i;
                for (i = 0; i <= n - 32; i += 32) {
                    __asm__ volatile (
                        "movups (%1), %%xmm0;"
                        "movups 16(%1), %%xmm1;"
                        "movups %%xmm0, (%0);"
                        "movups %%xmm1, 16(%0);"
                        : 
                        : "r"(d + i), "r"(s + i)
                        : "xmm0", "xmm1", "memory"
                    );
                }
                s += i;
                d += i;
                n -= i;
            }
            size_t i;
            for (i = 0; i <= n - 8; i += 8) {
                *(uint64_t*)(d + i) = *(uint64_t*)(s + i);
            }
            s += i;
            d += i;
            n -= i;
        }
    }
    
    for (size_t i = 0; i < n; ++i) {
        d[i] = s[i];
    }
    
    return dest;
}