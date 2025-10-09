#include <stddef.h>

void *mem_chr(const void *s, int c, size_t n) {
    const unsigned char *p = s;
    unsigned char uc = c;
    
    if (n <= 0)
        return NULL;
    
    size_t i = 0;
    
    while (i < n) {
        if (p[i] == uc)
            return (void *)(p + i);
        i++;
    }
    
    return NULL;
}