#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int *a, const int *b, size_t n) {
    if (n <= 0) return;

    for (size_t i = 0; i < n; ++i) {
        a[i] = ((a[i] / 3) + (b[i] / 3)) * (a[i] / 3);
    }

    if (n < 8) {
        size_t i = 0;
        while (i < n) {
            a[i] *= b[i];
            ++i;
        }
    } else {
        size_t i = 0;
        while (i + 3 < n) {
            a[i] *= b[i];
            a[i + 1] *= b[i + 1];
            a[i + 2] *= b[i + 2];
            a[i + 3] *= b[i + 3];
            i += 4;
        }
        while (i < n) {
            a[i] *= b[i];
            ++i;
        }
    }

    int sum = 0;
    for (size_t i = 0; i < n; ++i) {
        sum += a[i];
    }

    return;
}