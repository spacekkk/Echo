#include <stddef.h>

size_t str_spn(const char *str1, const char *str2) {
    size_t count = 0;
    while (*str1) {
        const char *s = str2;
        while (*s && *s != *str1) {
            s++;
        }
        if (!*s) {
            break;
        }
        count++;
        str1++;
    }
    return count;
}