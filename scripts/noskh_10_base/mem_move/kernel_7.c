#include <stddef.h>

void *mem_move(void *dest, const void *src, size_t n) {
    unsigned char *d = dest;
    const unsigned char *s = src;
    
    if (d < s || d >= s + n) {
        for (; n >= 8; n -= 8) {
            *(unsigned long *)d = *(const unsigned long *)s;
            d += 8;
            s += 8;
        }
        for (; n > 0; n--) {
            *d++ = *s++;
        }
    } else {
        d += n;
        s += n;
        for (; n >= 8; n -= 8) {
            s -= 8;
            d -= 8;
            *(unsigned long *)d = *(const unsigned long *)s;
        }
        for (; n > 0; n--) {
            *--d = *--s;
        }
    }

    return dest;
}