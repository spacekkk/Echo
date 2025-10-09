#include <stddef.h>

void str_cpy(char *dest, const char *src) {
    size_t i = 0;
    while ((dest[i] = src[i]) != '\0') {
        i++;
    }
}