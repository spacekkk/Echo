#include <limits.h>

int min_elt(const int *arr, int n) {
    if (n <= 0) {
        return INT_MAX;
    }

    int min_value = INT_MAX;
    int i = 0;

    for (; i + 8 <= n; i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (arr[i + j] < min_value) {
                min_value = arr[i + j];
            }
        }
    }

    for (; i < n; ++i) {
        if (arr[i] < min_value) {
            min_value = arr[i];
        }
    }

    return min_value;
}