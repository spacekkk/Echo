#include <stdint.h>

int prod_elts(int *arr, int n) {
    if (n <= 0)
        return 1;

    int64_t prod = 1;
    int i;

    for (i = 0; i + 8 <= n; i += 8) {
        prod *= (int64_t)arr[i] * arr[i + 1] * arr[i + 2] * arr[i + 3] *
                arr[i + 4] * arr[i + 5] * arr[i + 6] * arr[i + 7];
    }

    for (; i < n; ++i) {
        prod *= arr[i];
    }

    return (int)prod;
}