#include <stddef.h>

size_t strspn(const char *s, const char *reject) {
    const char *ptr1;
    const char *ptr2;

    for (ptr1 = s; *ptr1; ptr1++) {
        for (ptr2 = reject; *ptr2; ptr2++) {
            if (*ptr1 == *ptr2) {
                return ptr1 - s;
            }
        }
    }
    return ptr1 - s;
}