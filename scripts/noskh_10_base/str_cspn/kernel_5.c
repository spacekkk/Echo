#include <stddef.h>

size_t str_cspn(const char *str1, const char *str2) {
    const char *s1, *s2;
    char c;

    for (s1 = str1; *s1; s1++) {
        for (s2 = str2; (c = *s2); s2++) {
            if (c == *s1) {
                return s1 - str1;
            }
        }
    }
    return s1 - str1;
}