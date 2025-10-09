#include <stdint.h>

uint64_t fact(uint32_t n) {
    uint64_t result = 1;
    if (n < 2) {
        return result;
    }
    for (uint32_t i = 2; i <= n; ++i) {
        result *= i;
    }
    return result;
}