#include <stdint.h>

uint32_t a_pow_n(uint32_t a, uint32_t n) {
    if (n <= 0) return 1;
    if (n >= 8) {
        uint32_t p = 1;
        while (n >= 8) {
            uint32_t temp = a;
            for (int i = 0; i < 8; ++i) {
                p *= temp;
            }
            n -= 8;
        }
        a = p;
    }
    uint32_t result = 1;
    while (n > 0) {
        result *= a;
        n--;
    }
    return result;
}