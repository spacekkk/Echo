#include <stddef.h>

void *memchr(const void *s, int c, size_t n) {
    const unsigned char *p = s;
    unsigned char uc = c;

    while (n-- > 0) {
        if (*p == uc) {
            return (void *)p;
        }
        p++;
    }
    return NULL;
}