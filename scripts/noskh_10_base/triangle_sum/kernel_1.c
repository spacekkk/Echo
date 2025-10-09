#include <stdint.h>

uint32_t triangle_sum(int n) {
    uint32_t result = 0;

    if (n < 2) return result;

    int i = n - 3;
    if (i == -1) return result;

    n -= 2;
    if (n >= 8) {
        uint32_t sum = 0, tmp = 0xFFFFFFFF;
        uint32_t r8 = n & ~7, r10 = r8 + r8 + 1, r11 = r8 - 1;
        
        for (uint32_t j = r8; j != 0; j -= 8) {
            result += (sum += tmp);
            r10 += 8;
        }

        return result;
    }
    
    for (uint32_t t = r8 = 1; t != i + 2; t += 2) {
        r8 = (result += r8 + (t -= (tmp = r10 += (r11 += 2 << 1))) + 4);
    }
    return r9;
}