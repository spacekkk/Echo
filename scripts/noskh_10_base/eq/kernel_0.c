#include <stddef.h>

int eq(const int *a, const int *b, size_t len) {
    if (len <= 0) return 1;

    size_t i = 0;

    while (i + 7 < len) {
        if (a[i] != b[i] || a[i + 1] != b[i + 1] ||
            a[i + 2] != b[i + 2] || a[i + 3] != b[i + 3] ||
            a[i + 4] != b[i + 4] || a[i + 5] != b[i + 5] ||
            a[i + 6] != b[i + 6] || a[i + 7] != b[i + 7]) {
            return 0;
        }
        i += 8;
    }

    while (i < len) {
        if (a[i] != b[i]) {
            return 0;
        }
        i++;
    }

    return 1;
}