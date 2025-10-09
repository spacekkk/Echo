#include <stdint.h>

uint64_t fact(uint32_t n) {
    if (n < 2) return 1;

    uint64_t result = 1;
    while (n > 1) {
        result *= n;
        n--;
    }

    return result;
}