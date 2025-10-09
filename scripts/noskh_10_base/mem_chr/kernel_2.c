#include <stddef.h>

void *mem_chr(const void *s, int c, size_t n) {
    const unsigned char *p = s;
    unsigned char uc = c;

    for (size_t i = 0; i < n; ++i) {
        if (*p == uc)
            return (void *)p;
        p++;
    }
    return NULL;
}