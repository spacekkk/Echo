#include <stdint.h>

uint32_t triangle_sum(uint32_t n) {
    uint32_t sum = 0;

    if (n < 2) {
        return sum;
    }

    int r9 = n - 3;
    if (r9 == -1) {
        return sum;
    }

    n -= 2;
    if (n >= 8) {
        uint32_t r8 = n & ~7;
        uint32_t r11 = r8 - 1;
        uint32_t r10 = r8 * 2 + 1;
        
        for (uint32_t i = r8; i != 0; i -= 8) {
            uint32_t sum_temp = (r10 * (r8 / 2)) >> 1;
            r8 -= 8;
            sum += sum_temp;
        }
        
        n -= r8;
    }

    int r10 = 1;
    int r11 = ~0u;
    for (int r11 = 0; r11 <= r9; r11++) {
        uint32_t r8 = sum;
        sum = (r11 * n) / r8 + r10 + r8;
        r10 += 2;
        n += 2;
    }

    return sum;
}