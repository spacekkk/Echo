#include <limits.h>

void multiply_min_diff(const int *a, const int *b, int *c, int n) {
    if (n <= 0) return;

    int min_diff = 10000;
    for (int i = 0; i < n; i++) {
        int diff = a[i] - b[i];
        if (diff < min_diff) min_diff = diff;
    }

    for (int i = 0; i < n; i++) {
        c[i] = (a[i] - min_diff) * (a[i] - min_diff);
    }
}