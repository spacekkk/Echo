#include <stddef.h>

void *mem_chr(const void *s, int c, size_t n) {
    if (n <= 0) {
        return NULL;
    }

    size_t i = 0;
    const unsigned char *p = s;
    unsigned char uc = (unsigned char)c;

    for (; i < n; i++) {
        if (p[i] == uc) {
            return (void *)(p + i);
        }
    }

    return NULL;
}