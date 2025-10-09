#include <stdint.h>

uint32_t triangle_sum(uint32_t n) {
    if (n < 2) return 0;

    uint32_t sum = 0;
    uint32_t i = n - 2;

    if (i >= 8) {
        uint32_t r8 = i & ~7;
        uint32_t j = (r8 * (r8 + 1)) / 2;
        uint32_t k = r8 / 2;
        uint32_t t = (k * ((2 * r8 + 1) + k)) / 3;
        sum += 4 * t + 2 * j;
        i = r8;
    }
    
    uint32_t r9 = n - 3;
    while (i > r9) {
        sum += (i * (i + 1)) / 2;
        --i;
    }

    if (i != n - 2)
        return sum + ((i + 1) * i) / 2;

    return sum;
}