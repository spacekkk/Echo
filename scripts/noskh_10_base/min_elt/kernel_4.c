#include <limits.h>

int min_elt(int *arr, int size) {
    if (size <= 0) return INT_MAX;

    int min_val = INT_MAX;
    int i = 0;

    if (size >= 8) {
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; ++j) {
                if (arr[i + j] < min_val) {
                    min_val = arr[i + j];
                }
            }
        }
    }

    for (; i < size; ++i) {
        if (arr[i] < min_val) {
            min_val = arr[i];
        }
    }

    return min_val;
}