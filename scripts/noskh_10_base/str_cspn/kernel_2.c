#include <stddef.h>

size_t str_cspn(const char *s1, const char *s2) {
    const char *p = s1;
    const char *q;
    
    while (*p) {
        q = s2;
        while (*q) {
            if (*p == *q) {
                return p - s1;
            }
            q++;
        }
        p++;
    }
    
    return p - s1;
}