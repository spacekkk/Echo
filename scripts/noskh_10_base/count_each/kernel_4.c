#include <stdint.h>

void count_each(int n, uint32_t *arr) {
    if (n <= 0) {
        return;
    }

    uint64_t mul = 3435973837ULL;

    while (1) {
        int temp = n;
        uint64_t result = (uint64_t)temp * mul;
        uint32_t idx = result >> 35;

        idx *= 10;
        int remain = temp - idx;
        arr[remain] += 1;

        if (n <= 9) {
            break;
        }

        n = idx / 10;
    }
}