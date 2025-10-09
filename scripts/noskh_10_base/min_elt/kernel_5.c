#include <limits.h>

int min_elt(int* arr, int size) {
    if (size <= 0) return INT_MAX;

    int min_value = INT_MAX;
    int i = 0;

    while (size >= 8) {
        for (int j = 0; j < 8; j++) {
            if (arr[i + j] < min_value) {
                min_value = arr[i + j];
            }
        }
        i += 8;
        size -= 8;
    }

    while (size > 0) {
        if (arr[i] < min_value) {
            min_value = arr[i];
        }
        i++;
        size--;
    }

    return min_value;
}