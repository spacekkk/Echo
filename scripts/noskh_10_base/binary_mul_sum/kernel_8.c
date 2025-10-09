#include <stddef.h>

int binary_mul_sum(int *a, int *b, size_t n) {
    if (n <= 0) return 0;

    size_t i;
    int sum = 0;

    if (n >= 8) {
        for (i = 0; i < n / 8 * 8; i += 8) {
            a[i] += b[i];
            a[i + 1] += b[i + 1];
            a[i + 2] += b[i + 2];
            a[i + 3] += b[i + 3];
            a[i + 4] += b[i + 4];
            a[i + 5] += b[i + 5];
            a[i + 6] += b[i + 6];
            a[i + 7] += b[i + 7];

            sum += a[i] * b[i];
            sum += a[i + 1] * b[i + 1];
            sum += a[i + 2] * b[i + 2];
            sum += a[i + 3] * b[i + 3];
            sum += a[i + 4] * b[i + 4];
            sum += a[i + 5] * b[i + 5];
            sum += a[i + 6] * b[i + 6];
            sum += a[i + 7] * b[i + 7];
        }
    }

    for (; i < n; ++i) {
        a[i] += b[i];
        sum += a[i] * b[i];
    }

    return sum;
}