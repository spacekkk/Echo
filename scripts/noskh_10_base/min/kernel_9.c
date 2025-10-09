#include <limits.h>

int min(int *arr, int n) {
    if (n <= 0) {
        return -1;
    }

    int min_value = INT_MAX;
    int min_index = -1;

    for (int i = 0; i + 3 < n; i += 4) {
        if (arr[i] < min_value) {
            min_value = arr[i];
            min_index = i;
        }
        if (arr[i + 1] < min_value) {
            min_value = arr[i + 1];
            min_index = i + 1;
        }
        if (arr[i + 2] < min_value) {
            min_value = arr[i + 2];
            min_index = i + 2;
        }
        if (arr[i + 3] < min_value) {
            min_value = arr[i + 3];
            min_index = i + 3;
        }
    }

    for (int i = (n & ~3); i < n; i++) {
        if (arr[i] < min_value) {
            min_value = arr[i];
            min_index = i;
        }
    }

    return min_index;
}