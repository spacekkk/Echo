#include <stddef.h>

void *mem_chr(const void *s, int c, size_t n) {
    unsigned char *p = (unsigned char *)s;
    unsigned char ch = (unsigned char)c;

    while (n--) {
        if (*p == ch)
            return p;
        p++;
    }
    return NULL;
}