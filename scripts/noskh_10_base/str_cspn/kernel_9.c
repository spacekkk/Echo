#include <stddef.h>

size_t str_cspn(const char *s, const char *reject) {
    const char *ptr = s;
    while (*ptr) {
        const char *r = reject;
        while (*r) {
            if (*ptr == *r) {
                return ptr - s;
            }
            r++;
        }
        ptr++;
    }
    return ptr - s;
}