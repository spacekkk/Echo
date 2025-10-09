#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int *a, const int *b, size_t n) {
    size_t i;
    if (n <= 0) {
        return;
    }

    size_t loop_bound = n & ~7;
    for (i = 0; i < loop_bound; i += 8) {
        a[i] = b[i] / 3 * a[i];
        a[i + 1] = b[i + 1] / 3 * a[i + 1];
        a[i + 2] = b[i + 2] / 3 * a[i + 2];
        a[i + 3] = b[i + 3] / 3 * a[i + 3];
        a[i + 4] = b[i + 4] / 3 * a[i + 4];
        a[i + 5] = b[i + 5] / 3 * a[i + 5];
        a[i + 6] = b[i + 6] / 3 * a[i + 6];
        a[i + 7] = b[i + 7] / 3 * a[i + 7];
    }

    for (; i < n; ++i) {
        a[i] = b[i] / 3 * a[i];
    }
}