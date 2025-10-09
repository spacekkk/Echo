#include <limits.h>

int min(int *arr, int n) {
    if (n <= 0) {
        return -1; // 4294967295 as unsigned result to indicate error
    }

    int min_value = INT_MAX;
    int min_index = -1;

    int m = n & ~3;
    int remainder = n & 3;

    for (int i = 0; i < m; i += 4) {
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

    for (int i = m; i < m + remainder; i++) {
        if (arr[i] < min_value) {
            min_value = arr[i];
            min_index = i;
        }
    }

    return min_index;
}