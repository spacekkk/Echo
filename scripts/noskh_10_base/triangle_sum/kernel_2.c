#include <stdint.h>

uint64_t triangle_sum(uint32_t n) {
    uint64_t sum = 0;
    if (n < 2) {
        return 0;
    }

    int32_t limit = (n > 8) ? (n & ~7) - 1 : 0;
    
    for (int32_t k = 0, base = n - 2; k < limit; k += 8) {
        uint64_t a0 = k + 0, a1 = k + 1, a2 = k + 2, a3 = k + 3;
        uint64_t a4 = k + 4, a5 = k + 5, a6 = k + 6, a7 = k + 7;
        
        uint64_t part0 = (a0 * (a0 + 1)) / 2 + (a1 * (a1 + 1)) / 2;
        uint64_t part1 = (a2 * (a2 + 1)) / 2 + (a3 * (a3 + 1)) / 2;
        uint64_t part2 = (a4 * (a4 + 1)) / 2 + (a5 * (a5 + 1)) / 2;
        uint64_t part3 = (a6 * (a6 + 1)) / 2 + (a7 * (a7 + 1)) / 2;
        
        sum += part0 + part1 + part2 + part3;
    }

    if (n <= 8) {
        uint32_t remaining = n - 2;
        uint64_t temp = 0;
        uint64_t c = UINT64_C(8589934591);
        for (uint32_t i = 0; i <= remaining; ++i) {
            uint64_t temp_sum = sum;
            temp_sum += (temp * (temp + 1)) / 2;
            temp += 2; c++;
            while (temp < c) {
                sum = (sum + temp_sum + ((temp * temp - temp) / 2) + 2);
                temp++;
            }
            sum += temp_sum;
        }
    }
    return sum;
}