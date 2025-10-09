#include <stddef.h>

int str_ncmp(const char* s1, const char* s2, size_t n) {
    size_t i;
    int diff = 0;

    for (i = 0; i < n; i++) {
        unsigned char c1 = (unsigned char) s1[i];
        unsigned char c2 = (unsigned char) s2[i];

        if (c1 == '\0' || c2 == '\0' || diff != 0) {
            break;
        }

        diff = c1 - c2;
    }

    if (diff > 0) return 1;
    if (diff < 0) return -1;
    return 0;
}