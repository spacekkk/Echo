#include <stddef.h>

size_t str_spn(const char *s, const char *accept) {
    const char *ptr = s;
    while (*ptr) {
        const char *a = accept;
        while (*a) {
            if (*ptr == *a) {
                break;
            }
            a++;
        }
        if (*a == '\0') {
            break;
        }
        ptr++;
    }
    return ptr - s;
}