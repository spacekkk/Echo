#include <limits.h>

int min_elt(int *arr, int n) {
    if (n <= 0) return INT_MAX;

    int min = INT_MAX;
    int i = 0;

    while (n >= 8) {
        for (int j = 0; j < 8; j++) {
            if (arr[i + j] < min) {
                min = arr[i + j];
            }
        }
        i += 8;
        n -= 8;
    }

    for (; i < n; i++) {
        if (arr[i] < min) {
            min = arr[i];
        }
    }

    return min;
}