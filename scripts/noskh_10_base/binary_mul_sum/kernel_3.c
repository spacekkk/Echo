#include <stddef.h>
#include <stdint.h>

int binary_mul_sum(int32_t *a, int32_t *b, size_t n) {
    if (n <= 0) return 0;

    int32_t sum = 0;
    size_t i = 0;

    while ((i + 8) <= n) {
        for (size_t j = 0; j < 8; j++) {
            sum += a[i + j] + b[i + j];
            a[i + j] += b[i + j];
        }
        i += 8;
    }

    for (; i < n; i++) {
        sum += a[i] + b[i];
        a[i] += b[i];
    }

    return sum;
}