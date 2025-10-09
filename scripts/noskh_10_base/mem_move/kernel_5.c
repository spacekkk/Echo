#include <stddef.h>

void mem_move(void *dest, const void *src, size_t n) {
    const char *s = src;
    char *d = dest;

    if (s < d && d < s + n) {
        s += n;
        d += n;
        while (n--) {
            *(--d) = *(--s);
        }
    } else {
        while (n--) {
            *d++ = *s++;
        }
    }
}