#include <limits.h>

int min_elt(int* arr, int size) {
    if (size <= 0) return INT_MAX;

    int min_val = INT_MAX;
    int i = 0;

    while (i < (size & ~7)) {
        for (int j = 0; j < 8; j++) {
            if (arr[i + j] < min_val) {
                min_val = arr[i + j];
            }
        }
        i += 8;
    }

    while (i < size) {
        if (arr[i] < min_val) {
            min_val = arr[i];
        }
        i++;
    }

    return min_val;
}