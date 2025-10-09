#include <limits.h>

int min_elt(int *arr, int n) {
    if (n <= 0) return INT_MAX;

    int min_val = INT_MAX;
    int i = 0;

    for (; i + 8 <= n; i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (arr[i + j] < min_val) {
                min_val = arr[i + j];
            }
        }
    }

    for (; i < n; ++i) {
        if (arr[i] < min_val) {
            min_val = arr[i];
        }
    }

    return min_val;
}