#include <stddef.h>

void subtract_of_min_reverse(const int *a, const int *b, int *c, size_t n) {
    if (n <= 0) return;

    size_t limit = n & ~1;
    size_t i = 0;

    while (i < limit) {
        size_t j = n - i - 1;

        int min1 = (a[i] < b[j]) ? a[i] : b[j];
        c[i] = a[i] - min1;

        int min2 = (a[i + 1] < b[j - 1]) ? a[i + 1] : b[j - 1];
        c[i + 1] = a[i + 1] - min2;

        i += 2;
    }

    if (n & 1) {
        int min = (a[limit] < b[0]) ? a[limit] : b[0];
        c[limit] = a[limit] - min;
    }
}