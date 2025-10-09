#include <stddef.h>

size_t strspn(const char *s, const char *accept) {
    size_t count = 0;
    const char *p;

    while (*s) {
        for (p = accept; *p; p++) {
            if (*s == *p) {
                break;
            }
        }
        if (!*p) {
            break;
        }
        count++;
        s++;
    }

    return count;
}