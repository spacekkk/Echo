#include <stddef.h>

size_t str_cspn(const char *s, const char *reject) {
    const char *ptr_s = s;
    const char *ptr_reject;
    while (*ptr_s) {
        ptr_reject = reject;
        while (*ptr_reject) {
            if (*ptr_s == *ptr_reject)
                return ptr_s - s;
            ptr_reject++;
        }
        ptr_s++;
    }
    return ptr_s - s;
}