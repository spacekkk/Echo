#include <stddef.h>

void *mem_move(void *dest, const void *src, size_t n) {
    if ((unsigned char *)src < (unsigned char *)dest) {
        unsigned char *d = (unsigned char *)dest + n;
        const unsigned char *s = (const unsigned char *)src + n;
        while (n--) {
            *--d = *--s;
        }
    } else {
        unsigned char *d = (unsigned char *)dest;
        const unsigned char *s = (const unsigned char *)src;
        while (n--) {
            *d++ = *s++;
        }
    }
    return dest;
}