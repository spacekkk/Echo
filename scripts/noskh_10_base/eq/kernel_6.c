#include <stddef.h>
#include <stdbool.h>

bool eq(const int *a, const int *b, size_t n) {
    if (n <= 0) return true;

    size_t i = 0;
    size_t limit = n & -8;
    if (limit >= 8) {
        for (; i < limit; i += 16) {
            if (!(a[i] == b[i] && a[i+1] == b[i+1] && a[i+2] == b[i+2] && a[i+3] == b[i+3] &&
                  a[i+4] == b[i+4] && a[i+5] == b[i+5] && a[i+6] == b[i+6] && a[i+7] == b[i+7] &&
                  a[i+8] == b[i+8] && a[i+9] == b[i+9] && a[i+10] == b[i+10] && a[i+11] == b[i+11] &&
                  a[i+12] == b[i+12] && a[i+13] == b[i+13] && a[i+14] == b[i+14] && a[i+15] == b[i+15])) {
                return false;
            }
        }
    }

    for (; i < n; ++i) {
        if (a[i] != b[i]) {
            return false;
        }
    }

    return true;
}