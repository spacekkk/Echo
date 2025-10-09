#include <stdint.h>

int32_t prod_n_squared(int32_t n) {
    int32_t prod = 1;
    if (n >= 2) {
        for (int32_t i = 1; i <= n; i++) {
            prod *= i * i;
        }
    }
    return prod;
}