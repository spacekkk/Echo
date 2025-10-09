#include <stddef.h>

size_t str_cspn(const char *s, const char *reject) {
    size_t count = 0;
    while (*s) {
        const char *r = reject;
        while (*r) {
            if (*s == *r) {
                return count;
            }
            r++;
        }
        count++;
        s++;
    }
    return count;
}