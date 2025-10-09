#include <stddef.h>

void subtract_of_min_reverse(int *a, int *b, int *result, size_t n) {
    size_t i, j;
    for (i = 0, j = n - 1; i < n; ++i, --j) {
        int min_val = (b[j] < a[i]) ? b[j] : a[i];
        result[i] = a[i] - min_val;
    }
}