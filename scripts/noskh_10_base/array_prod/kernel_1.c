#include <stddef.h>

int array_prod(const int *arr, size_t n) {
    if (n <= 0) return 1;
    int r = 1;
    size_t i = 0;
    size_t limit = (n / 4) * 4;

    for (; i < limit; i += 4) {
        r *= arr[i] * arr[i + 1] * arr[i + 2] * arr[i + 3];
    }

    for (; i < n; i++) {
        r *= arr[i];
    }

    return r;
}