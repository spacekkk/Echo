#include <stddef.h>

size_t str_spn(const char *s, const char *accept) {
    size_t length = 0;
    while (*s) {
        const char *a = accept;
        while (*a) {
            if (*s == *a) {
                break;
            }
            a++;
        }
        if (!*a) {
            return length;
        }
        length++;
        s++;
    }
    return length;
}