#include <stddef.h>

size_t str_cspn(const char *s, const char *reject) {
    size_t i = 0;
    while (s[i]) {
        const char *r = reject;
        while (*r) {
            if (s[i] == *r) {
                return i;
            }
            r++;
        }
        i++;
    }
    return i;
}