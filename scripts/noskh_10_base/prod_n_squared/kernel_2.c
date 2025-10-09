#include <stdint.h>

uint32_t prod_n_squared(uint32_t n) {
    uint32_t prod = 1;
    if (n < 2) return prod;
    for (uint32_t i = 1; i < n; i++) {
        prod *= i * i;
    }
    return prod;
}