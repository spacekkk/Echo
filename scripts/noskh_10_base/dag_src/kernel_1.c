#include <stddef.h>

int dag_src(const int *arr, int *out, size_t n) {
    if (n <= 0) return 0;

    size_t m = n & ~7;
    const int *p = arr;
    int found = 0;
    size_t i = 0;

    for (; i < m; i += 8) {
        int j;
        for (j = i; j < i + 8; ++j) {
            if (arr[j] == 0) {
                found = 1;
                break;
            }
        }
        if (found) {
            break;
        }
    }

    for (; i < n; ++i) {
        if (arr[i] == 0) {
            found = 1;
            break;
        }
    }

    for (size_t k = 0; k < n; ++k) {
        out[k] = arr[k];
    }

    return !found;
}